#!/usr/bin/env python3
"""Additional finite proofs: pure-power queues and regular-language backward closure."""
import json,sys,math
from functools import lru_cache
from pathlib import Path
from collections import deque,Counter
ROOT=Path(__file__).resolve().parent

def power_certificate(w,p,phase):
    k=len(p)
    for b in range(1,min(64,len(w))+1):
        if len(w)%b:continue
        v=w[:b]
        if w!=v*(len(w)//b):continue
        weights=[]
        for j in range(k):
            out=''.join(p[(j+i)%k] for i,c in enumerate(v) if c=='1')
            if len(out)%b or out!=v*(len(out)//b):break
            weights.append(len(out)//b)
        if len(weights)!=k:continue
        for m in range(1,min(64,len(w)//b)+1):
            if all(sum(weights[(j+i*b)%k] for i in range(m))>=m for j in range(k)):
                return {'kind':'power_pass','word':v,'weights':weights,'minimum_copies':m,'phase':phase}
    return None

def power_run(w,p,limit=1000):
    phase=0
    for t in range(limit+1):
        if not w:return {'kind':'halt','t':t}
        proof=power_certificate(w,p,phase)
        if proof:return {'kind':'nonhalt','proof':'power_pass','entry':t,'certificate':proof}
        if t<limit:
            w=w[1:]+(p[phase] if w[0]=='1' else '')
            phase=(phase+1)%len(p)
    return None

def backward(w,p,cap=5000,length_cap=500):
    # L = suffix(W P*) is invariant under deleting a prefix and appending a
    # production. Membership: one suffix of W/a production, then full rules.
    full=tuple(set(s for s in p if s))
    suffixes={''}
    for s in (w,)+p:suffixes.update(s[i:] for i in range(len(s)))
    @lru_cache(None)
    def member(s):
        reachable={len(x) for x in suffixes if s.startswith(x)}
        for i in range(len(s)+1):
            if i in reachable:
                for x in full:
                    if s.startswith(x,i):reachable.add(i+len(x))
        return len(s) in reachable
    k=len(p);seen={(j,''):0 for j in range(k)};todo=deque(seen)
    while todo:
        j,s=todo.popleft()
        if (j,s)==(0,w):return {'kind':'halt','t':seen[j,s]}
        i=(j-1)%k
        candidates=['0'+s]
        if not p[i]:candidates.append('1'+s)
        elif s.endswith(p[i]):candidates.append('1'+s[:-len(p[i])])
        for x in candidates:
            if not member(x) or (i,x) in seen:continue
            if len(seen)>=cap or len(x)>length_cap:return None
            seen[i,x]=seen[j,s]+1;todo.append((i,x))
    return {'kind':'nonhalt','proof':'regular_backward','certificate':{'states':[[i,s] for i,s in seen]}}

def main():
    for n in (9,10):
        d=json.loads((ROOT/f'tag_{n}.json').read_text());rows=[]
        for r in d['rows']:
            if r['kind']=='unresolved':
                w=r['W'];p=tuple(r['P'])
                result=power_run(w,p)
                if result is None:result=backward(w,p)
                if result:
                    print(n,'proved',w,p,result['kind'],result.get('proof'),flush=True)
                    r={'W':w,'P':p,**result}
            rows.append(r)
        counts=Counter(r['kind'] for r in rows);mx=max(r['t'] for r in rows if r['kind']=='halt')
        summary={'N':n,'counts':dict(counts),'max_halt':mx,'witnesses':[[r['W'],r['P']] for r in rows if r['kind']=='halt' and r['t']==mx],
                 'proofs':dict(Counter(r.get('proof') for r in rows if r['kind']=='nonhalt'))}
        (ROOT/f'tag_refined_{n}.json').write_text(json.dumps({'summary':summary,'rows':rows},separators=(',',':'))+'\n')
        print('SUMMARY',summary,flush=True)
        print('LEFT',[(r['W'],r['P']) for r in rows if r['kind']=='unresolved'],flush=True)
if __name__=='__main__':main()
