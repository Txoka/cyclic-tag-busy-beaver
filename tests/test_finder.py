import sys,unittest
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
from finder.search import decode,discover,validate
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
if __name__=='__main__':unittest.main()
