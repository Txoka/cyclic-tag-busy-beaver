"""Export discoveries to proof-carrying records. A successful Lean build is still required."""
import argparse,json,sqlite3
from pathlib import Path
from .search import ROOT,decode
from .lean_literals import word,program,array,path,prefix,invariant_literal
from .checkpoints import emit_record

def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--db',type=Path,required=True);ap.add_argument('--checkpoint',type=int,default=256);args=ap.parse_args()
    if args.checkpoint<1:ap.error('--checkpoint must be positive')
    db=sqlite3.connect(args.db);n=int(db.execute("SELECT value FROM metadata WHERE key='size'").fetchone()[0])
    rows={rank:(json.loads(row),json.loads(inv) if inv else None) for rank,kind,row,inv in db.execute("SELECT rank,kind,row_json,invariant_json FROM cases WHERE kind!='unresolved'")}
    for rank,(r,_) in rows.items():assert 0<=rank<3**n and (r['W'],tuple(r['P']))==decode(rank,n)
    total=3**n-2**n;complete=len(rows)==total;bound=max((r['t'] for r,_ in rows.values() if r['kind']=='halt'),default=0)
    out=ROOT/f'lean/CyclicTag/Found/Size{n}';out.mkdir(parents=True,exist_ok=True)
    d=min(5,n);modules=[];chunks=[];record_arrays=[];long_records={}
    stages={k:[] for k in ('headers','states','segments','proofs','batches','final')}
    for j in range(3**d):
        group={rank:(r,inv) for rank,(r,inv) in rows.items() if rank%3**d==j}
        if not group and not complete:continue
        module=f'CyclicTag.Found.Size{n}.Batch{j:03d}';modules.append(module);stages['batches'].append(module);ns=f'CyclicTag.Found.Size{n}'
        imports=['import CyclicTag.ProofRecords'];lines=[];entries=['none']*(3**(n-d));seen_inv={}
        for rank,(r,inv) in sorted(group.items()):
            p=r['P'];w=r['W'];stem=f'case{rank}';record=f'record{rank}'
            duration=r['t'] if r['kind']=='halt' else r['entry']+r['period'] if r['proof']=='cycle' else inv['entry']
            if duration>args.checkpoint:
                long=emit_record(ROOT,n,rank,r,inv,args.checkpoint);long_records[rank]=long;imports.append('import '+long['module'])
                for stage,targets in long['stages'].items():stages[stage].extend(targets)
                lines.append(f'noncomputable def {record} : BoundRecord := {long["record"]}')
            else:
                if r['kind']=='halt':cert=f'.halt {r["t"]}'
                elif r['proof']=='cycle':cert=f'.cycle {r["entry"]} {r["period"]}'
                else:
                    assert inv
                    signature=json.dumps({k:v for k,v in inv.items() if k!='entry'},sort_keys=True)
                    if signature not in seen_inv:
                        name=f'invariant{rank}';seen_inv[signature]=name
                        lines += [f'noncomputable def data{rank} : InvariantData := {invariant_literal(inv)}',f'noncomputable def {name} : VerifiedInvariant := {{ toInvariantData := data{rank}, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }}']
                    cert=f'.direct {seen_inv[signature]} {inv["entry"]}'
                lines += [f'noncomputable def {stem} : Certificate := {cert}',f'noncomputable def {record} : BoundRecord := BoundRecord.ofCertificate #[] {program(p)} {word(w)} {bound} {stem} (by decide +kernel)']
            entries[rank//3**d]=f'(some {record})'
            if not complete:lines.append(f'theorem checked{rank} : checkRecord {record} {program(p)} {word(w)} {bound} = true := by decide +kernel')
        name=f'records{j}';chunk=f'chunk{j}';record_arrays.append((j,name));chunks.append(chunk)
        lines.append(f'noncomputable def {name} : Array (Option BoundRecord) := {array(entries)}')
        if complete:
            pre='['+','.join(prefix(j,d))+']'
            lines += [f'noncomputable def {chunk} : Bool := (codes {n-d}).all (fun suf => checkRecordCode (fun s => {name}.getD (rank (s.drop {d})) none) {bound} ({pre} ++ suf))',f'theorem {chunk}_ok : {chunk} = true := by decide +kernel']
        text=imports+['set_option maxRecDepth 1000000','set_option maxHeartbeats 0',f'namespace {ns}']+lines+[f'end {ns}'];(out/f'Batch{j:03d}.lean').write_text('\n'.join(text)+'\n')
    lines=['import '+m for m in modules]+['set_option maxRecDepth 1000000','set_option maxHeartbeats 0',f'namespace CyclicTag.Found.Size{n}']
    if complete:
        lines.append('noncomputable def pick : List Symbol → Option BoundRecord')
        for j,name in record_arrays:lines.append('  | '+' :: '.join(prefix(j,d)+['s'])+f' => {name}.getD (rank s) none')
        lines.append('  | _ => none');expression='true'
        for c in reversed(chunks):expression=f'({c} && {expression})'
        lines += [f'theorem all_checked : checkAllRecords pick {bound} {n} = true := by',f'  have h : (codes {d}).all (fun pre => (codes {n-d}).all (fun suf => checkRecordCode pick {bound} (pre++suf))) = true := by',f'    change {expression} = true','    simp only ['+', '.join(c+'_ok' for c in chunks)+', Bool.true_and]',f'  exact all_of_chunks (checkRecordCode pick {bound}) {n-d} {d} h']
        wrank,witness=next((rank,r) for rank,(r,_) in rows.items() if r['kind']=='halt' and r['t']==bound);p=witness['P'];w=witness['W']
        if wrank in long_records:
            attainment=long_records[wrank]['halts'];namespace=long_records[wrank]['record'].rsplit('.',1)[0];pp=namespace+'.prog';ww=namespace+'.inputWord'
        else:
            pp=program(p);ww=word(w)
            literal,_,_=path(w,p,0,bound);lines.append(f'noncomputable def witnessPath : List State := {literal}');attainment='haltPathCheck_sound _ _ witnessPath (by decide +kernel)'
        lines += [f'theorem exact_value : ExactValue {n} {bound} :=',f'  ⟨checkAllRecords_sound pick {bound} {n} all_checked, {pp}, {ww},',f'    by decide, by decide, {attainment}⟩','#print axioms exact_value']
    lines.append(f'end CyclicTag.Found.Size{n}');target='Upper' if complete else 'Partial';(out/f'{target}.lean').write_text('\n'.join(lines)+'\n');stages['final']=[f'CyclicTag.Found.Size{n}.{target}']
    manifest={'size':n,'resolved':len(rows),'total':total,'discovery_complete':complete,'bound':bound,'lean_verified':False,'build_target':stages['final'][0],'stages':{k:sorted(set(v)) for k,v in stages.items()}}
    (out/'build-manifest.json').write_text(json.dumps(manifest,indent=2)+'\n');print(json.dumps({k:v for k,v in manifest.items() if k!='stages'}))
if __name__=='__main__':main()
