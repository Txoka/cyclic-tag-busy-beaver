#!/usr/bin/env python3
"""Independent verifier for the size-10, fixed-input cyclic-tag census.

Run: python3 verify.py
No discovery routines or other dependencies are imported.
"""
import gzip
import json
from collections import Counter,deque
from itertools import product
from math import gcd
from pathlib import Path
ROOT=Path(__file__).resolve().parent

def require(test, *context):
    if not test: raise ValueError(context or "Verification failed")

def queue_at(rules,t,initial="1"):
    q=deque(initial)
    for s in range(t):
        require(bool(q),rules,s,"premature halt")
        if q.popleft()=='1':q.extend(rules[s%len(rules)])
    return q

def after(rules,q,a,b):
    for s in range(a,b):
        require(bool(q),rules,s,"premature halt")
        if q.popleft()=='1':q.extend(rules[s%len(rules)])
    return q

def audit_dfa(p,dfa,entry,whole_pass,initial="1"):
    k=len(p);tab=dfa['trans'];fin=dfa['final'];starts=dfa['starts']
    n=len(fin)
    require(len(tab)==n and len(starts)==k and all(isinstance(v,bool) for v in fin))
    require(all(len(t)==2 and all(isinstance(v,int) and 0<=v<n for v in t) for t in tab))
    require(all(isinstance(v,int) and 0<=v<n and not fin[v] for v in starts))
    def advance(i,w):
        for x in w:i=tab[i][x=='1']
        return i
    require(fin[advance(starts[entry%k],queue_at(p,entry,initial))],p,"DFA entry")
    app=[[advance(q,w) for q in range(n)] for w in p]
    seen_nodes=0
    if whole_pass:
        # Simultaneously read the input and feed the emitted output. Test
        # each possible end phase (the starting phase for the output).
        for f in range(k):
            todo=deque((starts[j],starts[f],j) for j in range(k));seen=set(todo)
            while todo:
                a,b,j=todo.popleft()
                require(j!=f or not fin[a] or fin[b],p,"pass not closed")
                h=(j+1)%k
                for target in ((tab[a][0],b,h),(tab[a][1],app[j][b],h)):
                    if target not in seen:seen.add(target);todo.append(target)
            seen_nodes+=len(seen)
    else:
        for j in range(k):
            for bit in (0,1):
                # If bV is accepted now, check V P_j at next phase.
                a=tab[starts[j]][bit];b=starts[(j+1)%k]
                todo=deque([(a,b)]);seen={(a,b)}
                while todo:
                    x,y=todo.popleft()
                    require(not fin[x] or fin[app[j][y] if bit else y],p,"step not closed")
                    for z in range(2):
                        target=tab[x][z],tab[y][z]
                        if target not in seen:seen.add(target);todo.append(target)
                seen_nodes+=len(seen)
    return seen_nodes

def audit_trap(p,t,mask):
    k=len(p);m=gcd(k,*map(len,p))
    good={j for j in range(k) if mask>>j&1}
    q=queue_at(p,t)
    require((t+len(q))%m==1%m,p,"invalid tail phase")
    require(any(x=='1' and (t+j)%k in good for j,x in enumerate(q)),p,"no productive one")
    for j in good:
        for e in range(k):
            if (e-1)%m==0:
                require(any(x=='1' and (e+a)%k in good for a,x in enumerate(p[j])),p,"trap not closed")

def audit_factors(p,c):
    k=len(p)
    pairs=[(int(i),w) for i,w in c['sets']]
    require(pairs and all(0<=i<k and w and set(w)<={'0','1'} for i,w in pairs),p)
    good=set(pairs);widths=sorted({len(w) for i,w in good})
    def hit(w,phase):
        return any(((phase+j)%k,w[j:j+b]) in good
                   for b in widths for j in range(len(w)-b+1))
    entry=c['entry']
    require(isinstance(entry,int) and entry>=0 and hit(''.join(queue_at(p,entry)),entry%k),p,'factor entry')
    for i,w in good:
        output=''.join(p[(i+j)%k] for j,b in enumerate(w) if b=='1')
        require(all(hit(output,f) for f in range(k)),p,i,w,'factor not closed')
    return len(good)

def audit_labels(p,d):
    k=len(p);a=d['dfa'];tbl=a['trans'];fin=a['final'];starts=a['starts'];n=len(fin)
    require(len(tbl)==n and len(starts)==k and all(isinstance(v,bool) for v in fin))
    require(all(len(t)==k and all(isinstance(v,int) and 0<=v<n for v in t) for t in tbl))
    require(all(isinstance(v,int) and 0<=v<n and not fin[v] for v in starts))
    require(all(p),"a nonempty label word must encode a nonempty queue")
    def emit_rule(i,label):
        return tuple((i+j)%k for j,b in enumerate(p[label]) if b=='1'),(i+len(p[label]))%k
    def read(q,labels):
        for v in labels:q=tbl[q][v]
        return q
    def emit(i,w):
        out=[]
        for label in w:
            v,i=emit_rule(i,label);out.extend(v)
        return i,out
    w=(0,);i=1%k
    require(isinstance(d['entry_passes'],int) and d['entry_passes']>=1)
    for _ in range(1,d['entry_passes']):
        require(bool(w));i,w=emit(i,w)
    require(fin[read(starts[i],w)],p,'labeled entry')
    nodes=0
    for f in range(k):
        q=deque((starts[j],starts[f],j) for j in range(k));seen=set(q)
        while q:
            a,b,i=q.popleft()
            require(i!=f or not fin[a] or fin[b],p,'labeled pass not closed')
            for label in range(k):
                out,j=emit_rule(i,label)
                x=tbl[a][label],read(b,out),j
                if x not in seen:seen.add(x);q.append(x)
        nodes+=len(seen)
    return nodes

def rotate(p,t):
    t%=len(p)
    return p[t:]+p[:t]

def main():
    raw={}
    for l in gzip.decompress((ROOT/'census.txt.gz').read_bytes()).decode('utf-8').splitlines():
        p,typ,*args=l.split()
        require(p not in raw and typ in {'H','C','T','U'} and len(args)=={'H':1,'C':2,'T':2,'U':3}[typ],l)
        require(all(a.isdigit() for a in args),l);raw[p]=typ,list(map(int,args))
    universe={''.join(x) for x in product('01_',repeat=9)}
    require(set(raw)==universe,"census does not cover all raw descriptions")
    certs=json.loads(gzip.decompress((ROOT/'certificates.json.gz').read_bytes()))
    require(set(certs)<=universe)
    links=json.loads((ROOT/'equivalences.json').read_text())
    mergers={}
    for link in links:
        src,t,dst,u=(link[k] for k in ('src','t','dst','u'))
        require(src in universe and dst in universe and src!=dst and src not in mergers)
        p,q=src.split('_'),dst.split('_')
        require(isinstance(t,int) and isinstance(u,int) and t>=0 and u>=0)
        left,right=queue_at(p,t),queue_at(q,u)
        require(rotate(p,t)==rotate(q,u) and left and left==right,link,'false merger')
        mergers[src]=dst
    factor_words=0; nonhalters=set()
    counts=Counter();unresolved=[];maximum=-1; witness=[];states=0
    for code,(typ,a) in raw.items():
        p=code.split('_')
        if typ=='H':
            t,=a
            require(not queue_at(p,t),p,t,'not halted')
            counts['halt']+=1
            if t>maximum:maximum=t;witness=[]
            if t==maximum:witness.append(code)
        elif typ=='C':
            t,d=a;q=queue_at(p,t);saved=tuple(q)
            require(d>0 and d%len(p)==0 and bool(saved) and tuple(after(p,q,t,t+d))==saved,p,'not a cycle')
            counts['cycle']+=1;nonhalters.add(code)
        elif typ=='T':
            audit_trap(p,*a)
            counts['trap']+=1;nonhalters.add(code)
        elif code in certs:
            d=certs[code];kind=d['kind']
            if kind in {'step_dfa','pass_dfa'}:
                entry=d['entry']
                require(isinstance(entry,int) and entry>=0)
                states+=audit_dfa(p,d['dfa'],entry,kind=='pass_dfa')
            elif kind=='factors':
                factor_words+=audit_factors(p,d)
            elif kind=='label_dfa':
                states+=audit_labels(p,d)
            else:
                raise ValueError(f'Unsupported certificate: {kind}')
            counts[kind]+=1;nonhalters.add(code)
        else:
            unresolved.append(code)
    changed=True
    while changed:
        fixed=[c for c in unresolved if mergers.get(c) in nonhalters]
        changed=bool(fixed)
        if fixed:
            nonhalters.update(fixed);counts['equivalent_nonhalt']+=len(fixed)
            unresolved=[c for c in unresolved if c not in nonhalters]
    reduced=set(unresolved)
    for c in unresolved:
        path=set()
        while c in mergers and mergers[c] in reduced:
            require(c not in path,'cyclic merger list');path.add(c)
            c=mergers[c]
        reduced.difference_update(path)
    require(len(raw)==sum(counts.values())+len(unresolved))
    print(json.dumps(dict(total=len(raw),counts=counts,dfa_product_states=states,protected_factors=factor_words,unresolved=unresolved,unresolved_representatives=sorted(reduced),maximum_halt=maximum,witnesses=witness),indent=2))
if __name__=='__main__':main()
