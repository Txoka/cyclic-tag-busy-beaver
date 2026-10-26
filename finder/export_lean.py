"""Export discovery records as Lean certificates. Export is not verification."""
import argparse,json,sqlite3
from pathlib import Path
from .search import ROOT,decode

def word(w):return '['+','.join('true' if b=='1' else 'false' for b in w)+']'
def program(p):return '['+','.join(word(w) for w in p)+']'
def array(xs):return '#['+','.join(xs)+']'
def path(w,p,phase,n):
    states=[]
    for _ in range(n):
        if w:w=w[1:]+(p[phase] if w[0]=='1' else '');phase=(phase+1)%len(p)
        states.append('⟨'+word(w)+','+str(phase)+'⟩')
    return '['+','.join(states)+']',w,phase

def prefix(j,d):
    ds=[]
    for _ in range(d):j,b=divmod(j,3);ds.append(['.zero','.one','.separator'][b])
    return ds

def invariant_literal(inv):
    a='⟨'+array(f'({x},{y})' for x,y in inv['trans'])+','+array('true' if x else 'false' for x in inv['final'])+','+array(map(str,inv['starts']))+'⟩'
    graphs=array('⟨'+array(f'⟨{q},{r},{z},{o}⟩' for q,r,z,o in g)+'⟩' for g in inv['covers'])
    return '⟨'+program(inv['p'])+','+a+','+graphs+'⟩'

def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--db',type=Path,required=True);args=ap.parse_args()
    db=sqlite3.connect(args.db);n=int(db.execute("SELECT value FROM metadata WHERE key='size'").fetchone()[0])
    rows={rank:(json.loads(row),json.loads(inv) if inv else None) for rank,kind,row,inv in db.execute("SELECT rank,kind,row_json,invariant_json FROM cases WHERE kind!='unresolved'")}
    for rank,(r,_) in rows.items():assert (r['W'],tuple(r['P']))==decode(rank,n)
    total=3**n-2**n;complete=len(rows)==total;bound=max((r['t'] for r,_ in rows.values() if r['kind']=='halt'),default=0)
    out=ROOT/f'lean/CyclicTag/Found/Size{n}';out.mkdir(parents=True,exist_ok=True)
    d=min(5,n);modules=[];chunk_names=[];cert_names=[]
    for j in range(3**d):
        group={rank:(r,inv) for rank,(r,inv) in rows.items() if rank%3**d==j}
        if not group and not complete:continue
        module=f'CyclicTag.Found.Size{n}.Batch{j:03d}';modules.append(module);ns=f'CyclicTag.Found.Size{n}'
        lines=['import CyclicTag.Exact','set_option maxRecDepth 1000000','set_option maxHeartbeats 0',f'namespace {ns}']
        entries=['.halt 0']*(3**(n-d));seen_inv={}
        for rank,(r,inv) in sorted(group.items()):
            p=r['P'];w=r['W'];stem=f'case{rank}'
            if r['kind']=='halt':
                if r['t']>50:
                    lit,_,_=path(w,p,0,r['t']);lines.append(f'noncomputable def path{rank} : List State := {lit}');cert=f'.haltPath path{rank}'
                else:cert=f'.halt {r["t"]}'
            elif r['proof']=='cycle':
                if max(r['entry'],r['period'])>50:
                    a,ww,phase=path(w,p,0,r['entry']);b,_,_=path(ww,p,phase,r['period'])
                    lines += [f'noncomputable def entry{rank} : List State := {a}',f'noncomputable def cycle{rank} : List State := {b}'];cert=f'.cyclePath entry{rank} cycle{rank}'
                else:cert=f'.cycle {r["entry"]} {r["period"]}'
            else:
                assert inv
                sig=json.dumps({k:v for k,v in inv.items() if k!='entry'},sort_keys=True)
                if sig not in seen_inv:
                    name=f'invariant{rank}';seen_inv[sig]=name
                    lines += [f'noncomputable def data{rank} : InvariantData := {invariant_literal(inv)}',f'noncomputable def {name} : VerifiedInvariant := {{ toInvariantData := data{rank}, valid := checkAutomaton_correct _ _ _ (by decide +kernel) }}']
                cert=f'.direct {seen_inv[sig]} {inv["entry"]}'
            lines.append(f'noncomputable def {stem} : Certificate := {cert}');entries[rank//3**d]=stem
            if not complete:lines.append(f'theorem checked{rank} : checkBound #[] {program(p)} {word(w)} {bound} {stem} = true := by decide +kernel')
        cn=f'certificates{j}';chunk=f'chunk{j}';cert_names.append((j,cn));chunk_names.append(chunk)
        lines.append(f'noncomputable def {cn} : Array Certificate := {array(entries)}')
        if complete:
            pre='['+','.join(prefix(j,d))+']'
            lines += [f'noncomputable def {chunk} : Bool := (codes {n-d}).all (fun suf => checkCodeUsing #[] (fun s => ({cn}[rank (s.drop {d})]?).getD (.halt 0)) {bound} ({pre} ++ suf))',f'theorem {chunk}_ok : {chunk} = true := by decide +kernel']
        lines.append(f'end {ns}');(out/f'Batch{j:03d}.lean').write_text('\n'.join(lines)+'\n')
    lines=['import '+m for m in modules]+['set_option maxRecDepth 1000000','set_option maxHeartbeats 0',f'namespace CyclicTag.Found.Size{n}']
    if complete:
        lines.append('noncomputable def pick : List Symbol → Certificate')
        for j,cn in cert_names:lines.append('  | '+' :: '.join(prefix(j,d)+['s'])+f' => ({cn}[rank s]?).getD (.halt 0)')
        lines.append('  | _ => .halt 0');expr='true'
        for c in reversed(chunk_names):expr=f'({c} && {expr})'
        lines += [f'theorem all_checked : checkAllUsing #[] pick {bound} {n} = true := by',f'  have h : (codes {d}).all (fun pre => (codes {n-d}).all (fun suf => checkCodeUsing #[] pick {bound} (pre++suf))) = true := by',f'    change {expr} = true','    simp only ['+', '.join(c+'_ok' for c in chunk_names)+', Bool.true_and]',f'  exact all_of_chunks (checkCodeUsing #[] pick {bound}) {n-d} {d} h']
        witness=next(r for r,_ in rows.values() if r['kind']=='halt' and r['t']==bound);p=witness['P'];w=witness['W'];lit,_,_=path(w,p,0,bound)
        lines += [f'noncomputable def witnessPath : List State := {lit}',f'theorem exact_value : ExactValue {n} {bound} :=',f'  ⟨checkAllUsing_sound #[] pick {bound} {n} all_checked, {program(p)}, {word(w)},','    by decide, by decide, haltPathCheck_sound _ _ witnessPath (by decide +kernel)⟩','#print axioms exact_value']
    lines.append(f'end CyclicTag.Found.Size{n}');target='Upper' if complete else 'Partial';(out/f'{target}.lean').write_text('\n'.join(lines)+'\n')
    print(json.dumps({'size':n,'resolved':len(rows),'total':total,'discovery_complete':complete,'bound':bound,'lean_verified':False,'build_target':f'CyclicTag.Found.Size{n}.{target}'}))
if __name__=='__main__':main()
