#!/usr/bin/env python3
"""Untrusted compilation of existing tag proofs to one DFA invariant format."""
import sys,json,math,time
from pathlib import Path
from collections import Counter
from automata import DFA,NFA,predicate_dfa,regex_dfa,exclude_words,suffix_language,covers,lit,cat,alt,star
ROOT=Path(__file__).resolve().parents[1]
SOURCE=ROOT/'data/discovery';OUT=ROOT/'data'

def simulate(w,p,t):
    phase=0
    for _ in range(t):
        assert w
        w=w[1:]+(p[phase] if w[0]=='1' else '');phase=(phase+1)%len(p)
    return w,phase

def compile_invariant(r):
    w=r['W'];p=tuple(r['P']);k=len(p);method=r['proof'];entry=r.get('entry',0)
    if method=='elementary':
        if all('1' in s for s in p):
            a=predicate_dfa(k,lambda i:False,lambda s,b:s or bool(b),lambda s:s)
        else:
            assert all('0' not in s for s in p)
            entry=len(w)
            thresholds=[]
            for i in range(k):
                length=0;minimum=0
                for j in range(k):length+=len(p[(i+j)%k])-1;minimum=min(minimum,length)
                assert length>=0;thresholds.append(1-minimum)
            cap=max(thresholds)
            a=predicate_dfa(k,lambda i:(i,0,True),
                lambda s,b:(s[0],min(cap,s[1]+1),s[2] and bool(b)),
                lambda s:s[2] and s[1]>=thresholds[s[0]])
    elif method=='productive':
        good=set(r['good']);g=r['gcd'];e=r['end_residue']
        a=predicate_dfa(k,lambda i:(i,False),
            lambda s,b:((s[0]+1)%k,s[1] or bool(b) and s[0] in good),
            lambda s:s[1] and s[0]%g==e)
    elif method=='cycle':
        q,phase=simulate(w,p,entry);expressions=[[] for _ in p]
        for _ in range(r['period']):
            expressions[phase].append(lit(q))
            q=q[1:]+(p[phase] if q[0]=='1' else '');phase=(phase+1)%k
        a=regex_dfa([alt(*xs) for xs in expressions])
    elif method=='regular_backward':
        bad=[[] for _ in p]
        for i,s in r['certificate']['states']:bad[i].append(s)
        a=exclude_words(suffix_language(w,p),bad)
    elif method=='zero_cycle_invariant':
        z=r['certificate']['zero_rule']
        def transition(s,b):
            phase,first,last,valid=s
            return phase,b if first==2 else first,b,valid and not(last==0 and b==0)
        def accept(s):
            phase,first,last,valid=s
            if first==2:return True
            if not valid:return False
            i=(phase-z-1)%3
            return (last!=1 or first==1) if i==0 else (last!=0 or first==1) if i==1 else last==1
        base=predicate_dfa(k,lambda i:(i,2,2,True),transition,accept)
        bad=[[] for _ in p]
        for i,s in r['certificate']['backward_states']:bad[i].append(s)
        a=exclude_words(base,bad)
    elif method=='ones_skeleton':
        c=r['certificate'];good={tuple(x) for x in c['good']};inc=c['increment'];g=math.gcd(k,inc);coset=c['initial_end']%g
        def transition(s,b):
            pos,ones,flags=s
            if b:
                for e in range(k):
                    if ((e+inc*ones)%k,pos) in good:flags|=1<<e
                ones=(ones+1)%k
            return (pos+1)%k,ones,flags
        a=predicate_dfa(k,lambda i:(i,0,0),transition,
            lambda s:s[0]%g==coset and bool(s[2]&(1<<s[0])))
    elif method=='block_morphism':
        c=r['certificate'];rules=c['productions'];b=c['block_size'];phase=c['phase']
        live=set(rules)
        while True:
            nxt={x for x in live if any(y in live for y in rules[x])}
            if nxt==live:break
            live=nxt
        allblocks=alt(*(lit(x) for x in rules));goodblocks=alt(*(lit(x) for x in live))
        seq=star(allblocks);goodseq=cat(seq,goodblocks,seq)
        expressions=[[] for _ in p]
        for x in rules:
            output=''
            for t in range(b):
                mid=seq if x in live else goodseq
                expressions[(phase+t)%k].append(cat(lit(x[t:]),mid,lit(output)))
                if x[t]=='1':output+=p[(phase+t)%k]
        a=regex_dfa([alt(*xs) for xs in expressions])
    elif method=='power_pass':
        c=r['certificate'];v=c['word'];m=c['minimum_copies'];z=v*m
        expressions=[[] for _ in p]
        for phase in range(k):
            output=''
            for t in range(len(z)):
                expressions[(phase+t)%k].append(cat(lit(z[t:]),star(lit(v)),lit(output)))
                if z[t]=='1':output+=p[(phase+t)%k]
        a=regex_dfa([alt(*xs) for xs in expressions])
    else:raise ValueError(method)
    q,phase=simulate(w,p,entry)
    assert a.accept(q,phase),(w,p,method,entry,q,phase)
    return a,entry

registry=[];registry_ids={};compiled_cache={}
def get(r):
    p=tuple(r['P'])
    cachekey=json.dumps(r,sort_keys=True,separators=(',',':'))
    if cachekey in compiled_cache:return compiled_cache[cachekey]
    a,entry=compile_invariant(r)
    signature=(p,a.signature())
    if signature not in registry_ids:
        g=covers(p,a)
        idx=len(registry);registry_ids[signature]=idx
        registry.append({'p':p,'trans':a.trans,'final':a.final,'starts':a.starts,'covers':g,'method':r['proof']})
    result=registry_ids[signature],entry;compiled_cache[cachekey]=result
    return result

def main():
    OUT.mkdir(parents=True,exist_ok=True);allrows={};started=time.monotonic()
    for n in range(1,11):
        f='tag_final_10.json' if n==10 else 'tag_refined_9.json' if n==9 else f'tag_{n}.json'
        rows=json.loads((SOURCE/f).read_text())['rows'];entries=[]
        for r in rows:
            if r['kind']=='halt':proof=['halt',r['t']]
            elif r['proof']=='cycle':proof=['cycle',r['entry'],r['period']]
            else:
                idx,t=get(r);proof=['dfa',idx,t]
            entries.append({'w':r['W'],'p':r['P'],'proof':proof})
        allrows[n]=entries
        print(n,'registry',len(registry),'seconds',time.monotonic()-started,
              'largest DFA',max((len(x['trans']) for x in registry),default=0),flush=True)
    (OUT/'registry.json').write_text(json.dumps(registry,separators=(',',':'))+'\n')
    (OUT/'machines.json').write_text(json.dumps(allrows,separators=(',',':'))+'\n')
    print('Graph nodes total',sum(len(g) for r in registry for g in r['covers']),
          'max',max(len(g) for r in registry for g in r['covers']))
if __name__=='__main__':main()
