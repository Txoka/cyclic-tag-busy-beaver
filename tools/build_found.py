#!/usr/bin/env python3
"""Build exported finder proofs in bounded stages; do not infer a new exact value from discovery."""
import argparse,concurrent.futures,hashlib,json,re,shutil,subprocess,threading
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--size',type=int,required=True);ap.add_argument('--jobs',type=int,default=2);ap.add_argument('--lake',default=shutil.which('lake'));args=ap.parse_args()
    if not args.lake or args.jobs<1:ap.error('install lake or pass --lake; --jobs must be positive')
    manifest=json.loads((ROOT/f'lean/CyclicTag/Found/Size{args.size}/build-manifest.json').read_text());folder=ROOT/f'runs/build-{args.size}';folder.mkdir(parents=True,exist_ok=True);stop=threading.Event();lock=threading.Lock();lake=str(Path(args.lake).resolve())
    def build(target):
        if stop.is_set():return False
        p=subprocess.run([lake,'-d',str(ROOT/'lean'),'build',target],capture_output=True,text=True);log=p.stdout+p.stderr;(folder/(target.replace('.','_')+'.log')).write_text(log)
        with lock:
            print(target,'PASS' if p.returncode==0 else 'FAIL',flush=True)
            if p.returncode:print(log,flush=True);stop.set()
        return p.returncode==0
    for stage in ('headers','states','segments','proofs','batches','final'):
        with concurrent.futures.ThreadPoolExecutor(max_workers=args.jobs) as pool:results=list(pool.map(build,manifest['stages'][stage]))
        if not all(results):raise SystemExit(1)
    if manifest['discovery_complete']:
        bound=manifest['bound']
        if type(bound) is not int or bound<0:raise SystemExit('invalid bound metadata')
        target=f'CyclicTag.Found.Size{args.size}.Upper'
        audit=folder/'AuditResult.lean'
        audit.write_text(f'import {target}\nexample : CyclicTag.ExactValue {args.size} {bound} := CyclicTag.Found.Size{args.size}.exact_value\n#print axioms CyclicTag.Found.Size{args.size}.exact_value\n')
        p=subprocess.run([lake,'-d',str(ROOT/'lean'),'env','lean',str(audit)],capture_output=True,text=True)
        output=p.stdout+p.stderr;(folder/'axiom-audit.log').write_text(output)
        if p.returncode:print(output);raise SystemExit(p.returncode)
        reports=re.findall(r'depends on axioms: \[([^]]*)\]',output)
        allowed={'propext','Quot.sound','Classical.choice'}
        if not reports and 'does not depend on any axioms' not in output:raise SystemExit('missing axiom report')
        if any(set(r.split(', '))-allowed for r in reports):raise SystemExit('unapproved axiom dependency: '+output)
        digest=hashlib.sha256()
        paths=list((ROOT/f'lean/CyclicTag/Found/Size{args.size}').rglob('*.lean'))+[ROOT/'lean/CyclicTag'/name for name in ('Semantics.lean','Automata.lean','Checker.lean','Enumeration.lean','Exact.lean','ProofRecords.lean')]
        for path in sorted(paths):digest.update(str(path.relative_to(ROOT)).encode());digest.update(path.read_bytes())
        receipt={'size':args.size,'exact_value':bound,'target':target,'axiom_reports':reports,'proof_sources_sha256':digest.hexdigest()}
        (folder/'verified-receipt.json').write_text(json.dumps(receipt,indent=2)+'\n')
        print('LEAN BUILD AND TYPED AXIOM AUDIT PASS; exact value proved.',flush=True)
    else:print('LEAN BUILD PASS; resolved subset only, no exhaustive upper bound.',flush=True)
if __name__=='__main__':main()
