import json,sqlite3,subprocess,sys,tempfile,unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from finder.search import decode,discover,validate,connect
class FinderTests(unittest.TestCase):
    def test_exact_small_census(self):
        for n,expected in [(2,(5,0,1)),(3,(18,1,2)),(5,(185,26,6))]:
            counts={'halt':0,'nonhalt':0};best=0
            for rank in range(3**n):
                w,p=decode(rank,n)
                if not p:continue
                row={'W':w,'P':p,**discover(w,p,200)}
                self.assertNotEqual(row['kind'],'unresolved');validate(row);counts[row['kind']]+=1
                if row['kind']=='halt':best=max(best,row['t'])
            self.assertEqual((counts['halt'],counts['nonhalt'],best),expected)
    def test_forged_trace_rejected(self):
        with self.assertRaises(AssertionError):validate({'W':'1','P':['1'],'kind':'halt','t':3})
        with self.assertRaises(AssertionError):validate({'W':'1','P':['11'],'kind':'nonhalt','proof':'cycle','entry':0,'period':2})
    def test_cutoff_is_unresolved(self):
        self.assertEqual(discover('1',('1011','00',''),0,backward_cap=0)['kind'],'unresolved')
    def test_retry_does_not_starve_later_survivors(self):
        root=Path(__file__).resolve().parents[1]
        a={'W':'1','P':['1011','00',''],'kind':'unresolved'}
        b={'W':'1','P':['00','','1011'],'kind':'unresolved'}
        def rank(r):return sum(int(c)*3**i for i,c in enumerate(r['W']+''.join('2'+x for x in r['P'])))
        with tempfile.TemporaryDirectory() as folder:
            path=Path(folder)/'checkpoint.sqlite';db=connect(path)
            db.execute("INSERT INTO metadata VALUES ('size','10')")
            for i,r in enumerate((a,b)):
                db.execute('INSERT INTO cases VALUES (?,?,?,?,?,?)',(rank(r),'unresolved',0,json.dumps(r),None,i))
            db.commit();db.close()
            command=[sys.executable,'-m','finder.search','--size','10','--db',str(path),'--retry-unresolved','--steps','0','--backward-cap','0','--cases','1']
            subprocess.run(command,cwd=root,check=True,capture_output=True)
            subprocess.run(command,cwd=root,check=True,capture_output=True)
            db=sqlite3.connect(path);attempts=dict(db.execute('SELECT rank,attempt FROM cases'));db.close()
            self.assertGreater(attempts[rank(a)],1);self.assertGreater(attempts[rank(b)],attempts[rank(a)])
if __name__=='__main__':unittest.main()
