"""Untrusted checkpoint sampling; Lean verifies every short run and its composition."""
from .lean_literals import word,program,invariant_literal

def emit_record(root,size,rank,row,invariant=None,chunk=256,per_file=64,namespace=None):
    assert chunk>0
    kind='halt' if row['kind']=='halt' else 'cycle' if row['proof']=='cycle' else 'dfa'
    entry=row.get('entry',0) if kind=='cycle' else invariant['entry'] if kind=='dfa' else 0
    steps=row['t']-1 if kind=='halt' else entry+row['period'] if kind=='cycle' else entry
    assert steps>=0
    p=row['P'];w=row['W'];phase=0;states=[(w,phase)];spans=[];last=0;entry_index=0
    for t in range(1,steps+1):
        assert w,'source record empties too early'
        w=w[1:]+(p[phase] if w[0]=='1' else '');phase=(phase+1)%len(p)
        if t%chunk==0 or t==steps or kind=='cycle' and t==entry:
            states.append((w,phase));spans.append(t-last);last=t
            if t==entry:entry_index=len(states)-1
    if kind=='halt':assert w and not (w[1:]+(p[phase] if w[0]=='1' else ''))
    if kind=='cycle':assert row['period']>0 and states[-1]==states[entry_index] and states[-1][0]
    namespace=namespace or f'CyclicTag.Found.Size{size}.Long{rank}';out=(root/'lean').joinpath(*namespace.split('.'));out.mkdir(parents=True,exist_ok=True)
    options=['set_option maxHeartbeats 0','set_option maxRecDepth 1000000']
    (out/'Header.lean').write_text('\n'.join(['import CyclicTag.ProofRecords']+options+[f'namespace {namespace}',f'noncomputable def prog : Program := {program(p)}',f'noncomputable def inputWord : Word := {word(row["W"])}',f'end {namespace}'])+'\n')
    stages={'headers':[namespace+'.Header'],'states':[],'segments':[],'proofs':[namespace+'.Proof']}
    for page,start in enumerate(range(0,len(states),per_file)):
        lines=[f'import {namespace}.Header',f'namespace {namespace}']
        for i in range(start,min(start+per_file,len(states))):
            w,phase=states[i];literal='initial inputWord' if i==0 else f'⟨{word(w)},{phase}⟩'
            lines.append(f'noncomputable def state{i} : State := {literal}')
        lines.append(f'end {namespace}');name=f'States{page:04d}';(out/(name+'.lean')).write_text('\n'.join(lines)+'\n');stages['states'].append(namespace+'.'+name)
    for page,start in enumerate(range(0,len(spans),per_file)):
        end=min(start+per_file,len(spans));pages=sorted({i//per_file for i in range(start,end+1)})
        lines=[f'import {namespace}.States{j:04d}' for j in pages]+options+[f'namespace {namespace}']
        for i in range(start,end):lines.append(f'noncomputable def segment{i} : RunRecord prog := ⟨state{i},state{i+1},{spans[i]},by decide +kernel⟩')
        lines.append(f'end {namespace}');name=f'Segments{page:04d}';stages['segments'].append(namespace+'.'+name);(out/(name+'.lean')).write_text('\n'.join(lines)+'\n')
    lines=['import '+m for m in stages['segments']] or [f'import {namespace}.States0000']
    lines+=options+[f'namespace {namespace}']
    def compose(start,end,name):
        names=[f'segment{i}' for i in range(start,end)];level=0
        if not names:
            lines.append(f'noncomputable def {name} : RunRecord prog := ⟨state{start},state{start},0,rfl⟩');return
        while len(names)>1:
            nxt=[]
            for j in range(0,len(names),2):
                if j+1==len(names):nxt.append(names[j]);continue
                label=f'{name}Join{level}_{j//2}';lines.append(f'noncomputable def {label} : RunRecord prog := RunRecord.append {names[j]} {names[j+1]} rfl');nxt.append(label)
            names=nxt;level+=1
        lines.append(f'noncomputable def {name} : RunRecord prog := {names[0]}')
    if kind=='halt':
        compose(0,len(spans),'fullRun');time=row['t']
        lines += [f'theorem time_eq : fullRun.time={time-1} := by decide +kernel',f'theorem halts : HaltsAt prog (initial inputWord) {time} := by',
          '  have hr := fullRun.valid','  have hf : fullRun.first=initial inputWord := rfl','  rw [hf] at hr',
          '  have ht := halt_after_last prog (initial inputWord) fullRun.last fullRun.time hr (by decide +kernel) (by decide +kernel)',
          '  rw [time_eq] at ht','  exact ht',f'noncomputable def boundRecord : BoundRecord := BoundRecord.ofHalts prog inputWord {time} halts','#print axioms halts']
    else:
        compose(0,entry_index if kind=='cycle' else len(spans),'entryRun')
        if kind=='cycle':
            compose(entry_index,len(spans),'cycleRun')
            lines += ['theorem nonhalting : Nonhalting prog (initial inputWord) := by',
              '  have hc : run prog cycleRun.time cycleRun.first=cycleRun.first := cycleRun.valid.trans (by decide +kernel)',
              '  have hn := nonhalting_of_cycle prog cycleRun.first cycleRun.time (by decide +kernel) (by decide +kernel) hc',
              '  have hj : entryRun.last=cycleRun.first := rfl','  rw [← hj] at hn']
        else:
            lines += [f'noncomputable def data : InvariantData := {invariant_literal(invariant)}',
              'noncomputable def invariant : VerifiedInvariant := { toInvariantData := data, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }',
              'theorem nonhalting : Nonhalting prog (initial inputWord) := by',
              '  have hn := machine_nonhalting prog invariant.a invariant.covers invariant.valid entryRun.last (by decide +kernel) (by unfold StateAccept; decide +kernel)']
        lines += ['  have hr := entryRun.valid','  have hf : entryRun.first=initial inputWord := rfl','  rw [hf] at hr','  rw [← hr] at hn','  exact nonhalting_of_later prog (initial inputWord) entryRun.time hn',
          'noncomputable def boundRecord : BoundRecord := ⟨prog,inputWord,0,fun n hn => False.elim (nonhalting n hn.1)⟩','#print axioms nonhalting']
    lines.append(f'end {namespace}');(out/'Proof.lean').write_text('\n'.join(lines)+'\n')
    return {'module':namespace+'.Proof','record':namespace+'.boundRecord','halts':namespace+'.halts' if kind=='halt' else None,'stages':stages}
