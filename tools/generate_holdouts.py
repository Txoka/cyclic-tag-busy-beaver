#!/usr/bin/env python3
import csv,json
from pathlib import Path
root=Path(__file__).resolve().parents[1]
ms=json.loads((root/'data/machines.json').read_text())
def word(w):return '['+','.join('true' if b=='1' else 'false' for b in w)+']'
def program(p):return '['+','.join(word(w) for w in p)+']'
lines=['import CyclicTag.Registry','set_option maxRecDepth 1000000','set_option maxHeartbeats 0','namespace CyclicTag.Holdouts','open Generated']
for i,r in enumerate(csv.DictReader((root/'data/community_holdout_resolutions.csv').open())):
 p=r['program'].split('_');row=next(x for x in ms[str(int(r['fixed_size'])+1)] if x['p']==p and x['w']=='1');c=row['proof'];assert c[0]=='dfa',c
 idx,t=c[1:];pp=program(p)
 lines += [f'/-- Public holdout {r["program"]}, fixed-input size {r["fixed_size"]}. -/',f'theorem holdout_{i+1:02d} : Nonhalting {pp} (initial [true]) := by',f'  apply nonhalting_of_later _ _ {t}',f'  exact machine_nonhalting _ invariant{idx}.a invariant{idx}.covers invariant{idx}.valid _', '    (by decide +kernel) (by unfold StateAccept; decide +kernel)']
lines+=['end CyclicTag.Holdouts']
(root/'lean/CyclicTag/Holdouts.lean').write_text('\n'.join(lines)+'\n')
