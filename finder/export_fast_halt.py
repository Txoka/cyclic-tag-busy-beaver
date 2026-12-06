#!/usr/bin/env python3
"""Emit compact, kernel-checked Lean checkpoints for any cyclic-tag halt."""
import argparse
from pathlib import Path
import re
import sys

if hasattr(sys, "set_int_max_str_digits"):
    sys.set_int_max_str_digits(0)


def emit(root, module, program, initial, halts, chunk, per_file,
         checker="CyclicTag.FastHalt"):
    if not program or halts < 0 or chunk < 1 or per_file < 1:
        raise ValueError("use a nonempty program, nonnegative time and positive chunk sizes")
    if halts==0 and initial:
        raise ValueError("nonempty initial word cannot halt at time zero")
    if not re.fullmatch(r"[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)*",module):
        raise ValueError("invalid module name")
    if any(re.fullmatch(r"[01]*",w) is None for w in [*program,initial]):
        raise ValueError("binary words required")
    f=list(initial)
    start=0
    back=[]
    phase=0

    def num(bits):
        return int("".join(bits) or "0",2)

    def state():
        return f"packed {len(f)-start} {num(reversed(f[start:]))} {len(back)} {num(back)} {phase}"

    literal=[state()]
    count=[]
    before=halts-1
    prev=0
    for t in range(1,halts+1):
        if start==len(f):
            f,back=back,[]
            start=0
        if start==len(f):
            raise ValueError(f"source halts before step {t}")
        if f[start]=="1":
            back.extend(program[phase])
        start+=1
        phase=(phase+1)%len(program)
        if t<=before and (t%chunk==0 or t==before):
            literal.append(state())
            count.append(t-prev)
            prev=t
    if start!=len(f) or back:
        raise ValueError("source is not empty at the stated halt time")

    out=root.joinpath(*module.split("."))
    out.mkdir(parents=True,exist_ok=True)
    opt=["set_option maxHeartbeats 0","set_option maxRecDepth 1000000"]
    def word(s): return "["+",".join("true" if b=="1" else "false" for b in s)+"]"
    def put(name,lines):
        (out/(name+".lean")).write_text("\n".join(lines)+"\n")
    prefix=["open CyclicTag CyclicTag.FastHalt",*opt,f"namespace {module}"]
    def state_def(i):
        return f"def q{i} : Queue := {literal[i]}"
    put("Header",[f"import {checker}",*prefix,
        f"def prog : Program := [{','.join(map(word,program))}]",
        f"def w : Word := {word(initial)}",f"end {module}"])
    if halts==0:
        put("Proof",[f"import {module}.Header",*prefix,
             "theorem halts : HaltsAt prog (initial w) 0 := by",
             "  exact ⟨rfl, fun m hm => False.elim (Nat.not_lt_zero m hm)⟩",
             "noncomputable def boundRecord : BoundRecord := BoundRecord.ofHalts prog w 0 halts",
             "#print axioms halts",f"end {module}"])
        return out
    modules=[]
    for page,begin in enumerate(range(0,len(count),per_file)):
        end=min(begin+per_file,len(count))
        # Boundary definitions live in the header to keep joins definitionally equal,
        # and page-local definitions are never duplicated.
        rows=[f"import {module}.Header",*prefix]
        for i in range(begin+1,end):rows.append(state_def(i))
        for i in range(begin,end):
            rows.append(f"noncomputable def s{i} : RunRecord prog := segment prog {count[i]} q{i} q{i+1} (by decide +kernel)")
        name=f"Segments{page:04d}";modules.append(name)
        put(name,[*rows,f"end {module}"])
    header=out/"Header.lean"
    source=header.read_text()
    boundaries={0,len(count)}|set(range(0,len(count),per_file))
    header.write_text(source.removesuffix(f"end {module}\n")+"\n".join(state_def(i) for i in sorted(boundaries))+f"\nend {module}\n")

    imports=[f"import {module}.{m}" for m in (modules or ["Header"])]
    lines=[*imports,*prefix]
    names=[f"s{i}" for i in range(len(count))]
    level=0
    while len(names)>1:
        new=[]
        for i in range(0,len(names),2):
            if i+1==len(names):
                new.append(names[i]); continue
            name=f"join{level}_{i//2}"
            lines.append(f"noncomputable def {name} : RunRecord prog := RunRecord.append {names[i]} {names[i+1]} rfl")
            new.append(name)
        names=new
        level+=1
    lines += [f"noncomputable def full : RunRecord prog := {names[0]}" if names else
              "noncomputable def full : RunRecord prog := ⟨toState q0,toState q0,0,rfl⟩",
              f"theorem full_time : full.time = {before} := by decide +kernel",
              f"theorem halts : HaltsAt prog (initial w) {halts} := by",
              "  have he : full.first = initial w := rfl",
              "  have hr := full.valid",
              "  rw [he] at hr",
              "  have h := halt_after_last prog (initial w) full.last full.time hr (by decide +kernel) (by decide +kernel)",
              "  rw [full_time] at h",
              "  exact h",
              f"noncomputable def boundRecord : BoundRecord := BoundRecord.ofHalts prog w {halts} halts",
              "#print axioms halts",f"end {module}"]
    put("Proof",lines)
    return out


if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("program",help="underscore-separated binary appendants, e.g. 1001_1_00")
    ap.add_argument("time",type=int)
    ap.add_argument("--initial",default="1")
    ap.add_argument("--root",type=Path,default=Path("lean"))
    ap.add_argument("--module",default="CyclicTag.GeneratedHalt")
    ap.add_argument("--chunk",type=int,default=4096)
    ap.add_argument("--per-file",type=int,default=8)
    ap.add_argument("--checker",default="CyclicTag.FastHalt")
    args=ap.parse_args()
    print(emit(args.root,args.module,args.program.split("_"),args.initial,args.time,args.chunk,args.per_file,args.checker))
