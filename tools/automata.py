"""Finite automata construction for untrusted cyclic-tag certificate generators.
All generated invariants are checked independently, then certified in Lean.
"""
from collections import deque

class DFA:
    def __init__(self,trans,final,starts):self.trans=trans;self.final=final;self.starts=starts
    def run(self,w,q):
        for c in w:q=self.trans[q][int(c)]
        return q
    def accept(self,w,phase):return self.final[self.run(w,self.starts[phase])]
    def signature(self):return tuple(self.trans),tuple(self.final),tuple(self.starts)
    def minimize(self):
        # Reachability from all phase starts.
        ids={};order=[]
        def put(q):
            if q not in ids:ids[q]=len(order);order.append(q)
            return ids[q]
        for q in self.starts:put(q)
        for q in order:
            for r in self.trans[q]:put(r)
        tr=[tuple(ids[x] for x in self.trans[q]) for q in order]
        finals=[self.final[q] for q in order]
        part=[int(x) for x in finals]
        while True:
            groups={};new=[]
            for q in range(len(tr)):
                sig=(finals[q],tuple(part[dest] for dest in tr[q]))
                new.append(groups.setdefault(sig,len(groups)))
            if new==part:break
            part=new
        representatives={c:q for q,c in enumerate(part)}
        t=[tuple(part[x] for x in tr[representatives[c]]) for c in range(len(representatives))]
        f=[finals[representatives[c]] for c in range(len(representatives))]
        result=DFA(t,f,[part[ids[q]] for q in self.starts])
        # Canonical BFS numbering makes sharing independent of builder order.
        ids={};order=[]
        def put(q):
            if q not in ids:ids[q]=len(order);order.append(q)
            return ids[q]
        for q in result.starts:put(q)
        for q in order:
            for x in result.trans[q]:put(x)
        return DFA([tuple(ids[x] for x in result.trans[q]) for q in order],
                   [result.final[q] for q in order],[ids[q] for q in result.starts])

def predicate_dfa(k,initial,transition,accept):
    ids={};order=[]
    def put(q):
        if q not in ids:ids[q]=len(order);order.append(q)
        return ids[q]
    starts=[put(initial(i)) for i in range(k)]
    trans=[];final=[]
    for s in order:
        trans.append(tuple(put(transition(s,b)) for b in (0,1)))
        final.append(bool(accept(s)))
        if len(order)>20000:raise RuntimeError('Predicate DFA too large')
    return DFA(trans,final,starts).minimize()

# Compact regular-expression constructors. Builders below are untrusted.
def lit(s):return ('lit',s)
def cat(*xs):return ('cat',xs)
def alt(*xs):return ('alt',xs)
def star(x):return ('star',x)

class NFA:
    def __init__(self):self.eps=[];self.edges=[]
    def new(self):self.eps.append(set());self.edges.append([set(),set()]);return len(self.eps)-1
    def build(self,r):
        kind,x=r
        a=self.new();b=self.new()
        if kind=='lit':
            q=a
            for i,c in enumerate(x):
                z=b if i==len(x)-1 else self.new()
                self.edges[q][int(c)].add(z);q=z
            if not x:self.eps[a].add(b)
        elif kind=='cat':
            q=a
            for child in x:
                u,v=self.build(child);self.eps[q].add(u);q=v
            self.eps[q].add(b)
        elif kind=='alt':
            for child in x:
                u,v=self.build(child);self.eps[a].add(u);self.eps[v].add(b)
        elif kind=='star':
            u,v=self.build(x);self.eps[a]|={u,b};self.eps[v]|={u,b}
        else:raise ValueError(kind)
        return a,b
    def closure(self,seed):
        out=set(seed);todo=list(seed)
        while todo:
            q=todo.pop()
            for r in self.eps[q]:
                if r not in out:out.add(r);todo.append(r)
        return frozenset(out)
    def determinize(self,starts,finals):
        closures=[self.closure({q}) for q in range(len(self.edges))]
        ids={};order=[]
        def put(s):
            if s not in ids:ids[s]=len(order);order.append(s)
            return ids[s]
        roots=[put(self.closure(s)) for s in starts]
        trans=[];accept=[]
        for qs in order:
            row=[]
            for b in (0,1):
                nxt=set()
                for q in qs:
                    for z in self.edges[q][b]:nxt.update(closures[z])
                row.append(put(frozenset(nxt)))
            trans.append(tuple(row));accept.append(bool(qs&finals))
            if len(order)>20000:raise RuntimeError('Determinized DFA too large')
        return DFA(trans,accept,roots).minimize()

def regex_dfa(expressions):
    n=NFA();starts=[];finals=set()
    for r in expressions:
        a,b=n.build(r);starts.append({a});finals.add(b)
    return n.determinize(starts,finals)

def exclude_words(a,bad):
    # Product with a trie of the finitely many bad words, indexed by phase.
    edges=[{}];bad_final=[set()]
    for phase,words in enumerate(bad):
        for w in words:
            q=0
            for c in w:
                if c not in edges[q]:edges[q][c]=len(edges);edges.append({});bad_final.append(set())
                q=edges[q][c]
            bad_final[q].add(phase)
    dead=len(edges);edges.append({});bad_final.append(set())
    return predicate_dfa(len(a.starts),lambda i:(i,a.starts[i],0),
        lambda s,b:(s[0],a.trans[s[1]][b],edges[s[2]].get(str(b),dead)),
        lambda s:a.final[s[1]] and s[0] not in bad_final[s[2]])

def suffix_language(w,p):
    n=NFA();hub=n.new()
    def chain(q,s):
        for i,c in enumerate(s):
            z=hub if i==len(s)-1 else n.new()
            n.edges[q][int(c)].add(z);q=z
    if w:chain(n.new(),w)
    for s in p:
        if s:chain(hub,s)
    # Every NFA state is a possible suffix starting point.
    return n.determinize([set(range(len(n.edges))) for _ in p],{hub})

def covers(p,a):
    assert all(not a.final[q] for q in a.starts),'Accepts empty queue'
    result=[]
    for phase in range(len(p)):
        for b in (0,1):
            suffix=p[phase] if b else ''
            seed=(a.trans[a.starts[phase]][b],a.starts[(phase+1)%len(p)])
            ids={seed:0};nodes=[seed];out=[]
            def put(x):
                if x not in ids:ids[x]=len(nodes);nodes.append(x)
                return ids[x]
            for q,r in nodes:
                assert not a.final[q] or a.final[a.run(suffix,r)],(phase,b,q,r)
                nxt=[put((a.trans[q][c],a.trans[r][c])) for c in (0,1)]
                out.append((q,r,*nxt))
            result.append(out)
    return result
