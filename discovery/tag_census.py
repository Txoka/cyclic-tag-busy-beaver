#!/usr/bin/env python3
"""Raw cyclic-tag descriptions, size |W|+k+sum|P_i|.
Nonhalting is certified only by recurrence or preservation of a positive
number of ones. A cutoff means unresolved, not nonhalting.
"""
import itertools,json,math
from collections import Counter
from pathlib import Path

def compositions(total,fields):
    if fields==1:yield (total,);return
    for i in range(total+1):
        for tail in compositions(total-i,fields-1):yield (i,)+tail

def machines(n):
    for k in range(1,n+1):
        for lens in compositions(n-k,k+1):
            for v in range(1<<(n-k)):
                s=f'{v:0{n-k}b}' if n>k else ''
                fields=[];offset=0
                for length in lens:fields.append(s[offset:offset+length]);offset+=length
                yield fields[0],tuple(fields[1:])

def classify(w,p,limit):
    if '1' not in w:return 'halt'
    if all('1' not in x for x in p):return 'halt'
    # If only ones can be appended, process the original finite prefix first.
    # Afterwards the queue is unary, and its length has periodic increments.
    if all('0' not in x for x in p):
        phase=0
        for _ in range(len(w)):
            if not w:return 'halt'
            w=w[1:]+(p[phase] if w[0]=='1' else '')
            phase=(phase+1)%len(p)
        assert '0' not in w
        length=len(w);start=length
        for i in range(len(p)):
            if length==0:return 'halt'
            length+=len(p[(phase+i)%len(p)])-1
        if length==0:return 'halt'
        return 'nonhalt' if length>=start else 'halt'
    preserves_ones=all('1' in x for x in p)
    if preserves_ones:return 'nonhalt'
    seen=set();phase=0
    for t in range(limit+1):
        if not w:return 'halt'
        if '1' not in w:return 'halt'
        s=(w,phase)
        if s in seen:return 'nonhalt'
        if t==limit:return 'unresolved'
        seen.add(s)
        w=w[1:]+(p[phase] if w[0]=='1' else '')
        phase=(phase+1)%len(p)
    raise AssertionError

def main():
    output={}
    for n in range(1,11):
        count=Counter(classify(w,p,500) for w,p in machines(n))
        total=sum(count.values());assert total==3**n-2**n
        assert count['halt']>=(3**n-1)//2
        output[n]={'total':total,'counts':dict(count),'cutoff':500}
        print(n,total,dict(count),flush=True)
    Path(__file__).with_name('tag_census.json').write_text(json.dumps(output,indent=2)+'\n')
if __name__=='__main__':main()
