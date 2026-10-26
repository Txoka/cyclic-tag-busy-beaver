#!/usr/bin/env python3
"""Generate untrusted Lean literals and kernel-computed certificate checks."""
import json,math
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1];OUT=ROOT/'lean/CyclicTag/Generated';OUT.mkdir(parents=True,exist_ok=True)
reg=json.loads((ROOT/'data/registry.json').read_text())
def word(w):return '['+','.join('true' if b=='1' else 'false' for b in w)+']'
def program(p):return '['+','.join(word(w) for w in p)+']'
def array(xs):return '#['+','.join(xs)+']'
imports=[]
for batch,start in enumerate(range(0,len(reg),64)):
    name=f'Invariants{batch:03d}';imports.append('CyclicTag.Generated.'+name)
    lines=['import CyclicTag.Checker','set_option maxRecDepth 1000000','set_option maxHeartbeats 0','namespace CyclicTag.Generated']
    for i in range(start,min(start+64,len(reg))):
        r=reg[i]
        a='⟨'+array([f'({x},{y})' for x,y in r['trans']])+','+array(['true' if x else 'false' for x in r['final']])+','+array(map(str,r['starts']))+'⟩'
        g=array(['⟨'+array([f'⟨{q},{r},{z},{o}⟩' for q,r,z,o in graph])+'⟩' for graph in r['covers']])
        lines.append(f'def data{i} : InvariantData := ⟨{program(r["p"])},{a},{g}⟩')
        lines.append(f'def invariant{i} : VerifiedInvariant := {{ toInvariantData := data{i}, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }}')
    lines.append(f'def batch{batch:03d} : Array VerifiedInvariant := '+array([f'invariant{i}' for i in range(start,min(start+64,len(reg)))]))
    lines.append('end CyclicTag.Generated')
    (OUT/(name+'.lean')).write_text('\n'.join(lines)+'\n')
lines=['import '+s for s in imports]+['namespace CyclicTag.Generated','def registry : Array VerifiedInvariant := '+array([f'invariant{i}' for i in range(len(reg))]),'end CyclicTag.Generated']
(ROOT/'lean/CyclicTag/Registry.lean').write_text('\n'.join(lines)+'\n')
print('Generated',len(reg),'kernel-checked invariant declarations in',len(imports),'modules')
