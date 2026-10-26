"""Resumable discovery. A finite cutoff never certifies nontermination."""
import argparse,json,math,signal,sqlite3,sys,time
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]
sys.path[:0]=[str(ROOT/'discovery'),str(ROOT/'tools')]
from tag_census import classify
from tag_proofs import trap,block_proof,morphism
from tag_refine import power_certificate,backward
from tag_skeleton import skeleton_proof,zero_cycle_proof
from compile_certificates import compile_invariant
from automata import covers

def decode(rank,n):
    fields=['']
    for _ in range(n):
        rank,d=divmod(rank,3)
        if d==2:fields.append('')
        else:fields[-1]+=str(d)
    return fields[0],tuple(fields[1:])

def discover(w,p,limit,max_queue=20000,seen_bytes=8000000,backward_cap=1000):
    if classify(w,p,0)=='nonhalt':return {'kind':'nonhalt','proof':'elementary'}
    extra=skeleton_proof(w,p) or zero_cycle_proof(w,p)
    if extra:return extra
    original=w;phase=0;seen={};stored=0;k=len(p)
    g=math.gcd(k,*map(len,p));e=len(w)%g;good=trap(p,e)
    for t in range(limit+1):
        if not w:return {'kind':'halt','t':t}
        if len(w)>max_queue:return {'kind':'unresolved','t':t,'reason':'queue_limit'}
        if good and any(b=='1' and (phase+i)%k in good for i,b in enumerate(w)):
            return {'kind':'nonhalt','proof':'productive','entry':t,'good':sorted(good),'gcd':g,'end_residue':e}
        if t in (0,20,32,64,128,256,512,1024):
            cert=power_certificate(w,p,phase)
            if cert:return {'kind':'nonhalt','proof':'power_pass','entry':t,'certificate':cert}
            cert=block_proof(w,p,phase)
            if cert:return {'kind':'nonhalt','proof':'block_morphism','entry':t,'certificate':cert}
        state=w,phase
        if state in seen:return {'kind':'nonhalt','proof':'cycle','entry':seen[state],'period':t-seen[state]}
        if stored+len(w)<=seen_bytes:seen[state]=t;stored+=len(w)+64
        if t==limit:break
        w=w[1:]+(p[phase] if w[0]=='1' else '');phase=(phase+1)%k
    if backward_cap:
        result=backward(original,p,cap=backward_cap,length_cap=min(500,max_queue))
        if result:return result
    return {'kind':'unresolved','t':limit,'reason':'step_limit'}

def validate(row):
    """Discovery sanity check; Lean remains the formal verification boundary."""
    p=tuple(row['P']);w=row['W'];kind=row['kind']
    if kind=='unresolved':return None
    if kind=='halt':
        for t in range(row['t']):
            assert w,'claimed runtime is not first halting time'
            phase=t%len(p);w=w[1:]+(p[phase] if w[0]=='1' else '')
        assert not w
    elif row['proof']=='cycle':
        phase=0
        for _ in range(row['entry']):
            assert w;w=w[1:]+(p[phase] if w[0]=='1' else '');phase=(phase+1)%len(p)
        state=w,phase;assert w and row['period']>0
        for _ in range(row['period']):
            assert w;w=w[1:]+(p[phase] if w[0]=='1' else '');phase=(phase+1)%len(p)
        assert state==(w,phase)
    else:
        a,entry=compile_invariant(row);graphs=covers(p,a)
        return {'p':p,'trans':a.trans,'final':a.final,'starts':a.starts,'covers':graphs,'entry':entry}
    return None

def connect(path):
    db=sqlite3.connect(path);db.execute('PRAGMA journal_mode=WAL')
    db.execute('CREATE TABLE IF NOT EXISTS metadata (key TEXT PRIMARY KEY,value TEXT NOT NULL)')
    db.execute('CREATE TABLE IF NOT EXISTS cases (rank INTEGER PRIMARY KEY,kind TEXT NOT NULL,limit_steps INTEGER NOT NULL,row_json TEXT NOT NULL,invariant_json TEXT,attempt INTEGER NOT NULL DEFAULT 0)')
    if 'attempt' not in {r[1] for r in db.execute('PRAGMA table_info(cases)')}:
        db.execute('ALTER TABLE cases ADD COLUMN attempt INTEGER NOT NULL DEFAULT 0')
    return db

def summary(db,n):
    counts=dict(db.execute('SELECT kind,count(*) FROM cases GROUP BY kind'));total=3**n-2**n
    maximum=db.execute("SELECT max(json_extract(row_json,'$.t')) FROM cases WHERE kind='halt'").fetchone()[0] or 0
    return {'size':n,'total_descriptions':total,'classified_or_attempted':sum(counts.values()),'counts':counts,'lower_bound':maximum,'discovery_complete':sum(counts.values())==total and not counts.get('unresolved',0),'lean_verified':False}

def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--size',type=int,required=True);ap.add_argument('--db',type=Path,required=True)
    ap.add_argument('--steps',type=int,default=2000);ap.add_argument('--max-queue',type=int,default=20000);ap.add_argument('--seen-bytes',type=int,default=8000000)
    ap.add_argument('--case-seconds',type=float,default=3);ap.add_argument('--memory-mb',type=int,default=2048)
    ap.add_argument('--backward-cap',type=int,default=1000);ap.add_argument('--seconds',type=float,default=0);ap.add_argument('--cases',type=int,default=0)
    ap.add_argument('--retry-unresolved',action='store_true');ap.add_argument('--status',action='store_true');args=ap.parse_args()
    if args.size<1 or args.size>30 or min(args.steps,args.max_queue,args.seen_bytes,args.backward_cap,args.memory_mb,args.case_seconds,args.seconds,args.cases)<0:ap.error('invalid limits or size (1..30)')
    args.db.parent.mkdir(parents=True,exist_ok=True);db=connect(args.db)
    previous=db.execute("SELECT value FROM metadata WHERE key='size'").fetchone()
    if previous and int(previous[0])!=args.size:ap.error('checkpoint belongs to a different size')
    db.execute("INSERT OR IGNORE INTO metadata VALUES ('size',?)",(str(args.size),));db.commit()
    if args.status:print(json.dumps(summary(db,args.size),indent=2));return
    if args.memory_mb:
        import resource
        cap=args.memory_mb*1024*1024
        soft,hard=resource.getrlimit(resource.RLIMIT_AS)
        resource.setrlimit(resource.RLIMIT_AS,(min(cap,hard) if hard>0 else cap,hard))
    def alarm(*_):raise TimeoutError('per-case time limit')
    signal.signal(signal.SIGALRM,alarm)
    started=time.monotonic();attempted=0;attempt_order=db.execute('SELECT COALESCE(max(attempt),0) FROM cases').fetchone()[0]
    ranks=(r[0] for r in db.execute("SELECT rank FROM cases WHERE kind='unresolved' ORDER BY attempt,rank").fetchall()) if args.retry_unresolved else range(3**args.size)
    try:
        for rank in ranks:
            w,p=decode(rank,args.size)
            if not p:continue
            previous=db.execute('SELECT kind,limit_steps FROM cases WHERE rank=?',(rank,)).fetchone()
            if previous and (not args.retry_unresolved or previous[0]!='unresolved'):continue
            try:
                if args.case_seconds:signal.setitimer(signal.ITIMER_REAL,args.case_seconds)
                row={'W':w,'P':p,**discover(w,p,args.steps,args.max_queue,args.seen_bytes,args.backward_cap)}
                invariant=validate(row)
                row_json=json.dumps(row,separators=(',',':'));invariant_json=json.dumps(invariant,separators=(',',':')) if invariant else None
            except (AssertionError,ValueError,TimeoutError,MemoryError) as exc:
                reason='case_timeout' if isinstance(exc,TimeoutError) else 'memory_limit' if isinstance(exc,MemoryError) else 'certificate_rejected'
                row={'W':w,'P':p,'kind':'unresolved','reason':reason,'detail':str(exc)};invariant=None
                row_json=json.dumps(row,separators=(',',':'));invariant_json=None
            finally:signal.setitimer(signal.ITIMER_REAL,0)
            trap.cache_clear();morphism.cache_clear()
            attempt_order+=1
            db.execute('INSERT OR REPLACE INTO cases (rank,kind,limit_steps,row_json,invariant_json,attempt) VALUES (?,?,?,?,?,?)',(rank,row['kind'],max(args.steps,previous[1] if previous else 0),row_json,invariant_json,attempt_order));db.commit();attempted+=1
            if attempted%100==0:print(json.dumps(summary(db,args.size)),flush=True)
            if args.cases and attempted>=args.cases or args.seconds and time.monotonic()-started>=args.seconds:break
    except KeyboardInterrupt:print('Stopped; completed cases are checkpointed.',flush=True)
    print(json.dumps(summary(db,args.size),indent=2))
    db.close()
if __name__=='__main__':main()
