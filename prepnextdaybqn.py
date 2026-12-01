import os
import pathlib

currentyear = 2026
dry_run = False
path = pathlib.Path(__file__).resolve().absolute()
print(path, type(path))

aoc_dir = path.parent
print("aoc_dir:", aoc_dir)

input_dir = aoc_dir.joinpath(f"input/{str(currentyear)}")
print("input_dir:", input_dir)
solution_dir = aoc_dir.joinpath(str(currentyear))
print("solution_dir:", solution_dir)
existing = os.listdir(solution_dir)
print(existing)

for day in range(1, 26):
    basename = f"day{str(day).zfill(2)}"

    if basename + "part1.bqn" not in existing and not dry_run:
        for part in (1, 2):
            bqnname = f"{basename}part{part}.bqn"
            with open(solution_dir.joinpath(bqnname), "w") as f:
                f.write(
                    f"""# AoC {currentyear} {basename} part {part}
# use https://bqn.funmaker.moe/ (paste the puzzle input in its input box)

a ← •ParseFloat¨ 1 ↓ ¯1 ↓ (⊢ ∾⟜< •GetLine)•_while_(@ ≢ ¯1 ⊑ ⊢) ⟨""⟩
•Show a
"""
                )
            print("Created solution file:", solution_dir.joinpath(bqnname))
        testfilename = basename + "inputtest.txt"
        realfilename = basename + "input.txt"
        if testfilename not in os.listdir(input_dir):
            with open(input_dir.joinpath(testfilename), "w") as f:
                pass  # touch file
            print("Created test file:", input_dir.joinpath(testfilename))
        if realfilename not in os.listdir(input_dir):
            with open(input_dir.joinpath(realfilename), "w") as f:
                pass  # touch file
            print("Created real file:", input_dir.joinpath(realfilename))
        break
