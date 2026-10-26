"""Formatting only: generated Lean must still be checked."""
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
