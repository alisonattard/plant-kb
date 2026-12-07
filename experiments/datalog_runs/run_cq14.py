import time
from collections import defaultdict
from pathlib import Path
import clingo

DATALOG = Path(__file__).resolve().parent.parent / "datalog"
CONSUMERS = ["consumer1", "consumer2"]


def solve(program):
    control = clingo.Control(["--warn=no-atom-undefined"])
    control.add("base", [], program)
    control.ground([("base", [])])
    atoms = []
    result = control.solve(on_model=lambda m: atoms.extend(m.symbols(atoms=True)))
    if not result.satisfiable:
        raise RuntimeError("The knowledge base violates a constraint")
    return atoms


def main():
    program = "\n".join(f.read_text() for f in sorted(DATALOG.glob("*.lp")))
    times = []
    for _ in range(20):
        start = time.perf_counter()
        atoms = solve(program)
        times.append(time.perf_counter() - start)

    for c in CONSUMERS:
        rec = sorted(str(a.arguments[0]) for a in atoms
                     if a.name == "recommended" and str(a.arguments[1]) == c)
        print(f"{c}: {', '.join(rec) or 'no plants'}")
        fails = defaultdict(list)
        for a in atoms:
            if a.name == "fails" and str(a.arguments[1]) == c:
                fails[str(a.arguments[0])].append(str(a.arguments[2]))
        for p in sorted(fails):
            print(f"   {p:17} fails: {', '.join(sorted(fails[p]))}")
    print(f"reasoning time (ground+solve, mean of 20): {sum(times)/len(times)*1000:.1f} ms")


if __name__ == "__main__":
    main()
