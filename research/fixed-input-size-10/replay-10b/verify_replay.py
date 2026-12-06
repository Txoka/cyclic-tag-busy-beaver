"""Cross-check saved 10.1B-step replay logs; optionally validate a binary at small bounds."""
import argparse
from collections import deque
from itertools import product
from pathlib import Path
import subprocess

ROOT=Path(__file__).resolve().parent
LIMIT=10_100_000_000
EXPECT={
    '01011_0_1': 3366524373,
    '01_0_1101': 3366780264,
    '1011_00_1': 3366888407,
    '1011_0_10': 3366647727,
    '10_1011_0': 3366820065,
    '11010_1_0': 3366705236,
    '1101_01_0': 3366780266,
    '1_01011_0': 3366524374,
    '1_1011_00': 3366888408,
}
def row(line):
    code,kind,steps,qtag,queue,*rest=line.split()
    assert qtag=='queue'
    return code,(kind,int(steps),int(queue))
def rows(lines):
    out={}
    for line in lines:
        code,r=row(line)
        if code in out:
            raise ValueError(f'duplicate {code}')
        out[code]=r
    return out
def reference(code,cap):
    rules=code.split('_'); phase=0; q=deque('1')
    t=0
    while q and t<cap:
        if q.popleft()=='1':q.extend(rules[phase])
        phase=(phase+1)%len(rules); t+=1
    return 'cutoff' if q else 'halt',t,len(q)
def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--binary',type=Path)
    args=parser.parse_args()
    expected={code:('cutoff',LIMIT,n) for code,n in EXPECT.items()}
    files=['replay-scalar-pass.log','replay-scalar-pass-aliases.log']
    first=rows((ROOT/'replay-packed-nine.log').read_text().splitlines())
    second=rows(line for f in files for line in (ROOT/f).read_text().splitlines())
    if not first==second==expected:
        raise AssertionError((first,second,expected))
    print('Both implementations agree for all nine descriptions at 10,100,000,000.')
    if args.binary:
        codes=[''.join(p) for p in product('01_',repeat=9)]
        cap=512
        cp=subprocess.run([str(args.binary.resolve()),str(cap)],input='\n'.join(codes)+'\n',
                          text=True,capture_output=True,check=True)
        actual=rows(cp.stdout.splitlines())
        assert len(actual)==len(codes)
        for code in codes:
            assert actual[code]==reference(code,cap),(code,actual[code],reference(code,cap))
        print(f'Independent scalar pass matched Python deque for {len(codes)} inputs at {cap}.')
if __name__=='__main__':main()
