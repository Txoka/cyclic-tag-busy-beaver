"""Build local proof dependencies in bounded stages and audit the exact theorem."""
import concurrent.futures
import os
import re
import subprocess


def imports(lean_root, target):
    dependencies = {}
    pending = [target]
    while pending:
        module = pending.pop()
        if module in dependencies:
            continue
        path = lean_root.joinpath(*module.split('.')).with_suffix('.lean')
        children = {line.split()[1] for line in path.read_text().splitlines()
                    if line.startswith('import CyclicTag.')}
        dependencies[module] = children
        pending.extend(children)
    return dependencies


def build_modules(lean_root, target, jobs):
    # Lake owns all build traces. Scheduling the modules limits simultaneous kernel reductions.
    pending = imports(lean_root, target)
    total = len(pending)
    complete = set()
    running = {}
    env = dict(os.environ, LEAN_NUM_THREADS='1')

    def compile_module(module):
        return subprocess.run(['lake', 'build', module], cwd=lean_root, env=env,
                              stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)

    with concurrent.futures.ThreadPoolExecutor(max_workers=jobs) as pool:
        while pending or running:
            ready = sorted(m for m, deps in pending.items() if deps <= complete)
            for module in ready[:jobs - len(running)]:
                del pending[module]
                running[pool.submit(compile_module, module)] = module
            if not running:
                raise ValueError('cyclic Lean imports')
            finished, _ = concurrent.futures.wait(running, return_when=concurrent.futures.FIRST_COMPLETED)
            for future in finished:
                module = running.pop(future)
                result = future.result()
                if result.returncode:
                    raise RuntimeError(f'{module} failed\n{result.stdout}')
                complete.add(module)
                print(f'[{len(complete)}/{total}] {module}', flush=True)


def build_exact(lean_root, target, theorem, proposition, jobs=4):
    # Most incremental builds only need to check the newly generated top-level file.
    source = lean_root.joinpath(*target.split('.')).with_suffix('.lean')
    direct = [line.split()[1] for line in source.read_text().splitlines()
              if line.startswith('import ')]
    cached = subprocess.run(['lake', '--no-build', 'build', *direct], cwd=lean_root,
                            stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    if cached.returncode:
        build_modules(lean_root, target, jobs)
    else:
        subprocess.run(['lake', 'build', target], cwd=lean_root, check=True)

    audit = f'import {target}\nexample : {proposition} := {theorem}\n#print axioms {theorem}\n'
    result = subprocess.run(['lake', 'env', 'lean', '--stdin'], cwd=lean_root, input=audit,
                            text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    print(result.stdout, end='', flush=True)
    result.check_returncode()
    if result.stdout.strip() == f"'{theorem}' does not depend on any axioms":
        return
    report = re.fullmatch(rf"'{re.escape(theorem)}' depends on axioms:\s*\[([^\]]*)\]",
                          result.stdout.strip())
    if not report:
        raise ValueError(f'missing axiom report for {theorem}')
    unexpected = {name.strip() for name in report[1].split(',')} - {'propext', 'Quot.sound', 'Classical.choice'}
    if unexpected:
        raise ValueError(f'unapproved axiom dependencies: {", ".join(sorted(unexpected))}')
