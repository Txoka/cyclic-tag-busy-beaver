#!/usr/bin/env python3
import json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1];OUT=ROOT/'lean/CyclicTag/Generated'
D=json.loads((ROOT/'data/machines.json').read_text())
def word(w):return '['+','.join('true' if b=='1' else 'false' for b in w)+']'
def path(w,p,phase,n):
    states=[]
    for _ in range(n):
        if w:
            w=w[1:]+(p[phase] if w[0]=='1' else '');phase=(phase+1)%len(p)
        states.append('⟨'+word(w)+','+str(phase)+'⟩')
    return '['+','.join(states)+']',w,phase
for ns,rows in D.items():
    n=int(ns);entries=['.halt 0']*(3**n);seen=set();paths=[]
    for r in rows:
        code=r['w']+''.join('2'+s for s in r['p'])
        assert len(code)==n
        rank=sum(int(c)*3**i for i,c in enumerate(code));assert rank not in seen;seen.add(rank)
        p=r['proof']
        if p[0]=='halt' and p[1]>50:
            name=f'path{n}_{rank}'
            literal,_,_=path(r['w'],r['p'],0,p[1]);paths.append(f'noncomputable def {name} : List State := {literal}')
            entries[rank]=f'.haltPath {name}'
        elif p[0]=='cycle' and max(p[1:])>50:
            name=f'entry{n}_{rank}';other=f'cycle{n}_{rank}'
            literal,w,phase=path(r['w'],r['p'],0,p[1]);literal2,_,_=path(w,r['p'],phase,p[2])
            paths += [f'noncomputable def {name} : List State := {literal}',f'noncomputable def {other} : List State := {literal2}']
            entries[rank]=f'.cyclePath {name} {other}'
        else:
            entries[rank]=(f'.halt {p[1]}' if p[0]=='halt' else f'.cycle {p[1]} {p[2]}' if p[0]=='cycle' else f'.direct invariant{p[1]} {p[2]}')

    assert len(seen)==3**n-2**n
    text='import CyclicTag.Registry\nimport CyclicTag.Enumeration\nset_option maxRecDepth 1000000\nset_option maxHeartbeats 0\nnamespace CyclicTag.Generated\n'
    text+='\n'.join(paths)+'\n'
    d=min(5,n) if n>=9 else min(3,n)
    for j in range(3**d):
        text+=f'noncomputable def certChunk{n}_{j} : Array Certificate := #[\n'+',\n'.join(entries[j::3**d])+'\n]\n'
    text+=f'noncomputable def pick{n} : List Symbol → Certificate\n'
    for j in range(3**d):
        digits=[];q=j
        for _ in range(d):digits.append(['.zero','.one','.separator'][q%3]);q//=3
        text+='  | '+' :: '.join(digits+['s'])+f' => (certChunk{n}_{j}[rank s]?).getD (.halt 0)\n'
    text+='  | _ => .halt 0\nend CyclicTag.Generated\n'
    (OUT/f'Certificates{n}.lean').write_text(text)
    print(n,len(entries))
