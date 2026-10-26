#!/usr/bin/env python3
"""Phase-aware proof on the queue of ones, ignoring intervening zeros."""
import json,math
from collections import Counter,deque
from pathlib import Path
ROOT=Path(__file__).resolve().parent

def skeleton_proof(w,p):
    k=len(p);mods={len(x)%k for x in p}
    if len(mods)!=1:return None
    c=next(iter(mods));e=len(w)%k;g=math.gcd(c,k)
    controls=range(e%g,k,g)
    good={(a,i) for a in controls for i in range(k)}
    while True:
        nxt=set()
        for a,i in good:
            out=[(a+j)%k for j,b in enumerate(p[i]) if b=='1']
            if all(any(((d+c*j)%k,v) in good for j,v in enumerate(out)) for d in controls):nxt.add((a,i))
        if nxt==good:break
        good=nxt
    types=[i%k for i,b in enumerate(w) if b=='1']
    if any(((e+c*j)%k,i) in good for j,i in enumerate(types)):
        return {'kind':'nonhalt','proof':'ones_skeleton','certificate':{'increment':c,'initial_end':e,'good':[list(x) for x in sorted(good)]}}
    return None

def zero_cycle_proof(w,p):
    if len(p)!=3 or p.count('0')!=1:return None
    z=p.index('0')
    if not all(x=='0' or x and x[0]==x[-1]=='1' and '00' not in x for x in p):return None
    def member(i,s):
        if not s:return True
        if '00' in s:return False
        j=(i-z-1)%3
        return not (j==0 and s[-1]=='1' and s[0]!='1' or j==1 and s[-1]=='0' and s[0]!='1' or j==2 and s[-1]!='1')
    if not member(0,w):return None
    seen={(i,'') for i in range(3)};todo=deque(seen)
    while todo:
        j,s=todo.popleft();i=(j-1)%3
        candidates=['0'+s]
        if s.endswith(p[i]):candidates.append('1'+s[:-len(p[i])])
        for v in candidates:
            if not member(i,v) or (i,v) in seen:continue
            if len(seen)>=1000:return None
            seen.add((i,v));todo.append((i,v))
    if (0,w) in seen:return None
    return {'kind':'nonhalt','proof':'zero_cycle_invariant','certificate':{'zero_rule':z,'backward_states':[list(x) for x in sorted(seen)]}}

def main():
    d=json.loads((ROOT/'tag_refined_10.json').read_text());rows=[]
    for r in d['rows']:
        if r['kind']=='unresolved':
            p=tuple(r['P']);proof=skeleton_proof(r['W'],p) or zero_cycle_proof(r['W'],p)
            if proof:
                print('PROVED',r['W'],p,proof['proof'],flush=True)
                r={'W':r['W'],'P':p,**proof}
        rows.append(r)
    counts=Counter(r['kind'] for r in rows)
    summary={'N':10,'counts':dict(counts),'max_halt':max(r['t'] for r in rows if r['kind']=='halt'),
        'proofs':dict(Counter(r.get('proof') for r in rows if r['kind']=='nonhalt'))}
    (ROOT/'tag_final_10.json').write_text(json.dumps({'summary':summary,'rows':rows},separators=(',',':'))+'\n')
    print(summary)
if __name__=='__main__':main()
