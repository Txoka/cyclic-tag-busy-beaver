#!/usr/bin/env python3
import json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1];OUT=ROOT/'lean/CyclicTag/Generated'
PROGRESS=ROOT/'data/discovery'
V=json.loads((PROGRESS/'tag_verified.json').read_text())
F=json.loads((PROGRESS/'fixed_input_verified.json').read_text())
def word(w):return '['+','.join('true' if b=='1' else 'false' for b in w)+']'
def program(p):return '['+','.join(word(w) for w in p)+']'
def prefix(i,d):
    out=[]
    for _ in range(d):out.append(['.zero','.one','.separator'][i%3]);i//=3
    return '['+','.join(out)+']'
def path(w,p,t):
    states=[];phase=0
    for _ in range(t):
        assert w
        w=w[1:]+(p[phase] if w[0]=='1' else '');phase=(phase+1)%len(p)
        states.append('⟨'+word(w)+','+str(phase)+'⟩')
    return '['+','.join(states)+']'
modules=[]
def bounds(n,fixed=False):
    value=F[str(n)]['exact_BBCT'] if fixed else V[str(n)]['exact_BB']
    N=n+1 if fixed else n
    name=('FixedBounds' if fixed else 'Bounds')+str(n);modules.append(name)
    cb='checkFixedCodeUsing' if fixed else 'checkCodeUsing';ca='checkAllFixedUsing' if fixed else 'checkAllUsing';stem=('fixed' if fixed else 'variable')
    lines=['import CyclicTag.Registry',f'import CyclicTag.Generated.Certificates{N}','import CyclicTag.Exact',
           'set_option maxRecDepth 1000000','set_option maxHeartbeats 0','namespace CyclicTag.Generated']
    if n<=5:
        lines += [f'theorem {stem}_all_{n} : {ca} registry pick{N} {value} {n} = true := by decide +kernel']
    else:
        d=3;tail=n-d;chunks=[]
        for j in range(3**d):
            chunk=f'{stem}Chunk{n}_{j}'
            chunks.append(chunk)
            lines += [f'noncomputable def {chunk} : Bool := (codes {tail}).all (fun suf => {cb} registry pick{N} {value} ({prefix(j,d)} ++ suf))',
                      f'theorem {chunk}_ok : {chunk} = true := by decide +kernel']
        expr='true'
        for c in reversed(chunks):expr=f'({c} && {expr})'
        lines += [f'theorem {stem}_all_{n} : {ca} registry pick{N} {value} {n} = true := by',
                  f'  have h : (codes {d}).all (fun pre => (codes {tail}).all (fun suf => {cb} registry pick{N} {value} (pre ++ suf))) = true := by',
                  f'    change {expr} = true',
                  '    simp only ['+', '.join(c+'_ok' for c in chunks)+', Bool.true_and]',
                  f'  exact all_of_chunks ({cb} registry pick{N} {value}) {tail} {d} h']
    lines += ['end CyclicTag.Generated']
    (OUT/(name+'.lean')).write_text('\n'.join(lines)+'\n')
for n in range(1,11):bounds(n)
for n in range(1,9):bounds(n,True)
lines=['import CyclicTag.Generated.'+name for name in modules]
lines += ['set_option maxRecDepth 1000000','set_option maxHeartbeats 0','namespace CyclicTag.Results','open Generated']
for n in range(1,11):
    r=V[str(n)];value=r['exact_BB'];w,p=r['witnesses'][0]
    if value>50:
        lines += [f'noncomputable def witnessVariable{n} : List State := {path(w,p,value)}',
                  f'theorem variable_{n} : ExactValue {n} {value} :=',
                  f'  ⟨checkAllUsing_sound registry pick{n} {value} {n} variable_all_{n}, {program(p)}, {word(w)},',
                  f'    by decide, by decide, haltPathCheck_sound _ _ witnessVariable{n} (by decide +kernel)⟩']
    else:
        lines += [f'theorem variable_{n} : ExactValue {n} {value} :=',
            f'  exactValue_of_supplier registry pick{n} {n} {value} {program(p)} {word(w)}',
            f'    (by decide) (by decide) variable_all_{n} (by decide +kernel)']
for n in range(1,9):
    r=F[str(n)];value=r['exact_BBCT'];p=r['witnesses'][0]
    lines += [f'theorem fixed_{n} : ExactFixedValue {n} {value} :=',
        f'  exactFixedValue_of_supplier registry pick{n+1} {n} {value} {program(p)}',
        f'    (by decide) (by decide) fixed_all_{n} (by decide +kernel)']
r=F['9'];p=r['witnesses'][0]
lines += ['theorem fixed_9 : ExactFixedValue 9 717 :=',
          f'  ⟨fixedUpper_of_variable 9 717 variable_10.1, {program(p)},',
          '    by decide, by decide, haltPathCheck_sound _ _ witnessVariable10 (by decide +kernel)⟩',
          '#print axioms variable_10','#print axioms fixed_8','#print axioms fixed_9',
          'end CyclicTag.Results']
(ROOT/'lean/CyclicTag/Results.lean').write_text('\n'.join(lines)+'\n')
(ROOT/'lean/CyclicTag.lean').write_text('import CyclicTag.Results\nimport CyclicTag.Holdouts\nimport CyclicTag.ZFCBound\nimport CyclicTag.ZFCMachine\nimport CyclicTag.ProofRecords\n')
print('Generated',len(modules),'exhaustive bound modules and 19 exact-value theorems')
