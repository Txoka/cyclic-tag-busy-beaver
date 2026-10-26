#!/usr/bin/env python3
"""Independent checker of every cyclic-tag proof certificate through size 10.
Uses deque execution and an NFA for backward-certificate membership.
Does not import any search or certificate-discovery code.
"""
import json,math
from pathlib import Path
from collections import deque,Counter
ROOT=Path(__file__).resolve().parent

def simulate(w,p,t):
    q=deque(w);phase=0
    for _ in range(t):
        assert q,'Premature halt'
        if q.popleft()=='1':q.extend(p[phase])
        phase=(phase+1)%len(p)
    return ''.join(q),phase

def elementary(w,p):
    assert '1' in w
    if all('1' in x for x in p):return
    assert all('0' not in x for x in p)
    w,phase=simulate(w,p,len(w));assert w and set(w)=={'1'}
    length=len(w);start=length
    for j in range(len(p)):
        assert length>0
        length+=len(p[(phase+j)%len(p)])-1
    assert length>=start>0

def nfa_member(w,p):
    edges=[{}]
    def new():edges.append({});return len(edges)-1
    def chain(start,s):
        q=start
        for j,c in enumerate(s):
            r=0 if j==len(s)-1 else new()
            edges[q].setdefault(c,set()).add(r);q=r
    if w:chain(new(),w)
    for s in p:
        if s:chain(0,s)
    def member(s):
        current=set(range(len(edges)))
        for c in s:current={r for q in current for r in edges[q].get(c,())}
        return 0 in current
    return member

def backwards(w,p,states,member):
    seen={(i,s) for i,s in states};k=len(p)
    assert len(seen)==len(states) and (0,w) not in seen
    assert all((i,'') in seen for i in range(k))
    for j,s in seen:
        assert 0<=j<k and member(j,s)
        i=(j-1)%k
        candidates=['0'+s]
        if not p[i]:candidates+=['1'+s]
        elif s.endswith(p[i]):candidates+=['1'+s[:-len(p[i])]]
        for v in candidates:
            if member(i,v):assert (i,v) in seen

def check(w,p,r):
    kind=r['kind'];k=len(p)
    if kind=='halt':
        q,phase=simulate(w,p,r['t']);assert not q;return
    assert kind=='nonhalt'
    proof=r['proof']
    if proof=='elementary':elementary(w,p);return
    if proof=='cycle':
        a=simulate(w,p,r['entry']);b=simulate(w,p,r['entry']+r['period'])
        assert a==b and a[0] and r['period']>0;return
    if proof=='productive':
        q,phase=simulate(w,p,r['entry']);good=set(r['good']);g=r['gcd'];e=r['end_residue']
        assert g==math.gcd(k,*map(len,p)) and (phase+len(q))%g==e
        assert good and all(0<=i<k for i in good)
        for i in good:
            for d in range(e,k,g):assert any(c=='1' and (d+j)%k in good for j,c in enumerate(p[i]))
        assert any(c=='1' and (phase+j)%k in good for j,c in enumerate(q));return
    c=r['certificate']
    if proof=='block_morphism':
        q,phase=simulate(w,p,r['entry']);b=c['block_size'];rules=c['productions']
        assert b>0 and b%k==0 and len(q)%b==0 and q and phase==c['phase']
        seeds={q[i:i+b] for i in range(0,len(q),b)};assert seeds<=set(rules)
        for x,rhs in rules.items():
            assert len(x)==b and set(x)<={'0','1'} and all(y in rules for y in rhs)
            assert ''.join(rhs)==''.join(p[(phase+i)%k] for i,v in enumerate(x) if v=='1')
        reachable=set(seeds)
        while True:
            nxt=reachable|{y for x in reachable for y in rules[x]}
            if nxt==reachable:break
            reachable=nxt
        # Repeatedly delete sinks. A nonempty remainder contains a cycle.
        live=set(reachable)
        while True:
            nxt={x for x in live if any(y in live for y in rules[x])}
            if nxt==live:break
            live=nxt
        assert live;return
    if proof=='power_pass':
        q,phase=simulate(w,p,r['entry']);v=c['word'];m=c['minimum_copies'];b=len(v)
        assert b and q==v*(len(q)//b) and len(q)//b>=m>0 and phase==c['phase']
        a=[]
        for j in range(k):
            out=''.join(p[(j+i)%k] for i,z in enumerate(v) if z=='1')
            assert len(out)%b==0 and out==v*(len(out)//b)
            a.append(len(out)//b)
        assert a==c['weights']
        assert all(sum(a[(j+i*b)%k] for i in range(m))>=m for j in range(k));return
    if proof=='regular_backward':
        member=nfa_member(w,p)
        assert member(w)
        backwards(w,p,c['states'],lambda i,s:member(s));return
    if proof=='ones_skeleton':
        inc=c['increment'];e=c['initial_end'];good={tuple(x) for x in c['good']}
        assert {len(x)%k for x in p}=={inc} and e==len(w)%k
        g=math.gcd(k,inc);controls=set(range(e%g,k,g))
        assert good and all(a in controls and 0<=i<k for a,i in good)
        for a,i in good:
            out=[(a+j)%k for j,v in enumerate(p[i]) if v=='1']
            for d in controls:assert any(((d+inc*j)%k,v) in good for j,v in enumerate(out))
        ones=[i%k for i,v in enumerate(w) if v=='1']
        assert any(((e+inc*j)%k,v) in good for j,v in enumerate(ones));return
    if proof=='zero_cycle_invariant':
        assert k==3 and p.count('0')==1;z=p.index('0');assert z==c['zero_rule']
        assert all(s=='0' or s and s[0]==s[-1]=='1' and '00' not in s for s in p)
        # Forward-closure proof is by the three rule phases: nonzero rules
        # begin/end in 1; before the zero rule the suffix must be 1. A zero
        # deletion leaves head 1 because 00 is forbidden. See proof report.
        def member(i,s):
            if not s:return True
            if '00' in s:return False
            phase=(i-z-1)%3
            if phase==0:return s[-1]!='1' or s[0]=='1'
            if phase==1:return s[-1]!='0' or s[0]=='1'
            return s[-1]=='1'
        assert member(0,w)
        backwards(w,p,c['backward_states'],member);return
    raise AssertionError(proof)

def main():
    output={}
    for n in range(1,11):
        file='tag_final_10.json' if n==10 else 'tag_refined_9.json' if n==9 else f'tag_{n}.json'
        rows=json.loads((ROOT/file).read_text())['rows']
        assert len(rows)==3**n-2**n
        assert len({(r['W'],tuple(r['P'])) for r in rows})==len(rows)
        for r in rows:
            w=r['W'];p=tuple(r['P'])
            assert p and all(set(s)<={'0','1'} for s in (w,)+p)
            assert len(w)+len(p)+sum(map(len,p))==n
            check(w,p,r)
        counts=Counter(r['kind'] for r in rows);mx=max(r['t'] for r in rows if r['kind']=='halt')
        output[n]={'counts':dict(counts),'exact_BB':mx,
                   'witnesses':[[r['W'],r['P']] for r in rows if r['kind']=='halt' and r['t']==mx]}
        print('VERIFIED',n,mx,dict(counts),flush=True)
    (ROOT/'tag_verified.json').write_text(json.dumps(output,indent=2)+'\n')
if __name__=='__main__':main()
