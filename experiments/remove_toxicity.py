import random
from pathlib import Path
import clingo

DATALOG = Path(__file__).resolve().parent.parent / "datalog"
SHARES = [0.0, 0.25, 0.5, 0.75, 1.0]
RUNS = 100
CONSUMER = "alison"


def solve(program):
    control = clingo.Control(["--warn=no-atom-undefined"])
    control.add("base", [], program)
    control.ground([("base", [])])
    atoms = []
    result = control.solve(on_model=lambda m: atoms.extend(m.symbols(atoms=True)))
    if not result.satisfiable:
        raise RuntimeError("The knowledge base violates a constraint")
    return atoms


def compatible_plants(atoms):
    return {
        str(a.arguments[0])
        for a in atoms
        if a.name == "pet_compatible" and str(a.arguments[1]) == CONSUMER
    }


def main():
    program = "\n".join(f.read_text() for f in sorted(DATALOG.glob("*.lp")))
    baseline = solve(program)
    safe = compatible_plants(baseline)
    toxicity = sorted(f"{a}." for a in baseline if a.name == "contains_compound")
    stripped = "\n".join(
        line for line in program.splitlines()
        if not line.startswith("contains_compound(")
    )

    random.seed(42)
    print(f"{len(toxicity)} toxicity facts, {len(safe)} safe plants")
    print("removed  mean unsafe  max unsafe")
    for share in SHARES:
        keep = len(toxicity) - round(share * len(toxicity))
        unsafe = []
        for _ in range(RUNS):
            facts = "\n".join(random.sample(toxicity, keep))
            recommended = compatible_plants(solve(f"{stripped}\n{facts}"))
            unsafe.append(len(recommended - safe))
        print(f"{share:>7.0%}  {sum(unsafe) / RUNS:>11.2f}  {max(unsafe):>10}")


if __name__ == "__main__":
    main()