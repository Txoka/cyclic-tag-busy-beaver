#!/usr/bin/env python3
"""Proof-producing cyclic-tag census with phase-aware productive-rule traps."""
import json,sys,math,time,argparse
from collections import Counter
from functools import lru_cache
from pathlib import Path
ROOT=Path(__file__).resolve().parent

from tag_census import machines,classify

@lru_cache(None)
def trap(p,e):
    k=len(p);g=math.gcd(k,*map(len,p))
    allowed=range(e,k,g)
    residues=[{j%k for j,c in enumerate(s) if c=='1'} for s in p]
    good=set(range(k))
    while True:
        nxt={i for i in good if all(any((d+j)%k in good for j in residues[i]) for d in allowed)}
        if nxt==good:return frozenset(good)
        good=nxt

@lru_cache(maxsize=10000)
def morphism(p,phase,b,seeds):
    # One complete queue pass is a morphism on b-bit blocks if b is a
    # multiple of the rule count and all output lengths are multiples of b.
    todo=list(seeds);rules={}
    while todo:
        x=todo.pop()
        if x in rules:continue
        out=''.join(p[(phase+i)%len(p)] for i,c in enumerate(x) if c=='1')
        if len(out)%b:return None
        rhs=[out[i:i+b] for i in range(0,len(out),b)]
        rules[x]=rhs
        if len(rules)>256:return None
        todo.extend(y for y in rhs if y not in rules)
    active=set();done=set()
    def visit(x):
        if x in active:return True
        if x in done:return False
        active.add(x)
        if any(visit(y) for y in rules[x]):return True
        active.remove(x);done.add(x);return False
    cyclic=any(visit(x) for x in seeds)
    return {'cyclic':cyclic,'block_size':b,'phase':phase,'productions':rules}

def block_proof(w,p,phase):
    for b in range(len(p),min(48,len(w))+1,len(p)):
        if len(w)%b:continue
        seeds=tuple(sorted(set(w[i:i+b] for i in range(0,len(w),b))))
        if len(seeds)>256:continue
        proof=morphism(p,phase,b,seeds)
        if proof is not None and proof['cyclic']:return proof
    return None

def run(w,p,limit):
    old=classify(w,p,0)
    if old=='nonhalt':return {'kind':'nonhalt','proof':'elementary'}
    phase=0;seen={};k=len(p);g=math.gcd(k,*map(len,p))
    e=len(w)%g;good=trap(p,e)
    for t in range(limit+1):
        if not w:return {'kind':'halt','t':t}
        if good and any(c=='1' and (phase+i)%k in good for i,c in enumerate(w)):
            return {'kind':'nonhalt','proof':'productive','entry':t,'good':sorted(good),'gcd':g,'end_residue':e}
        if 20<=t<=64 or t>=128 and t&(t-1)==0:
            proof=block_proof(w,p,phase)
            if proof:return {'kind':'nonhalt','proof':'block_morphism','entry':t,'certificate':proof}
        s=(w,phase)
        if s in seen:return {'kind':'nonhalt','proof':'cycle','entry':seen[s],'period':t-seen[s]}
        if t==limit:return {'kind':'unresolved','t':t,'length':len(w),'queue':w,'phase':phase}
        seen[s]=t
        w=w[1:]+(p[phase] if w[0]=='1' else '')
        phase=(phase+1)%k

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--limit',type=int,default=10000);args=ap.parse_args()
    for n in range(1,11):
        started=time.monotonic();rows=[]
        for w,p in machines(n):rows.append({'W':w,'P':p,**run(w,p,args.limit)})
        counts=Counter(r['kind'] for r in rows);mx=max((r['t'] for r in rows if r['kind']=='halt'),default=0)
        summary={'N':n,'counts':dict(counts),'max_halt':mx,'witnesses':[[r['W'],r['P']] for r in rows if r['kind']=='halt' and r['t']==mx],
                 'proofs':dict(Counter(r.get('proof') for r in rows if r['kind']=='nonhalt')),'limit':args.limit,'seconds':time.monotonic()-started}
        assert len(rows)==3**n-2**n
        (ROOT/f'tag_{n}.json').write_text(json.dumps({'summary':summary,'rows':rows},separators=(',',':'))+'\n')
        print(json.dumps(summary),flush=True)
        print('survivors',[(r['W'],r['P']) for r in rows if r['kind']=='unresolved'][:20],flush=True)
if __name__=='__main__':main()
