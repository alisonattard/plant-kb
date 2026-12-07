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


def compatible_plants(atoms, predicate):
    return {
        str(a.arguments[0])
        for a in atoms
        if a.name == predicate and str(a.arguments[1]) == CONSUMER
    }


def main():
    program = "\n".join(f.read_text() for f in sorted(DATALOG.glob("*.lp")))
    baseline = solve(program)
    safe = compatible_plants(baseline, "pet_compatible")
    correct_cq15 = compatible_plants(baseline, "cq15")
    toxicity = sorted(f"{a}." for a in baseline if a.name == "contains_compound")
    stripped = "\n".join(
        line for line in program.splitlines()
        if not line.startswith("contains_compound(")
    )

    random.seed(0)
    print(f"{len(toxicity)} toxicity facts, {len(safe)} safe plants")
    print("removed  mean unsafe  max unsafe  mean unsafe CQ15")
    for share in SHARES:
        keep = len(toxicity) - round(share * len(toxicity))
        unsafe, unsafe_cq15 = [], []
        for _ in range(RUNS):
            facts = "\n".join(random.sample(toxicity, keep))
            atoms = solve(f"{stripped}\n{facts}")
            recommended = compatible_plants(atoms, "pet_compatible")
            unsafe.append(len(recommended - safe))
            unsafe_cq15.append(len(compatible_plants(atoms, "cq15") - correct_cq15))
        print(f"{share:>7.0%}  {sum(unsafe) / RUNS:>11.2f}  {max(unsafe):>10}  {sum(unsafe_cq15) / RUNS:>16.2f}")


if __name__ == "__main__":
    main()