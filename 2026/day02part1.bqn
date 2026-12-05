# AoC 2026 day02 part 1
# use https://bqn.funmaker.moe/ (paste the puzzle input in its input box)

input ← ⊑ 1 ↓ ¯1 ↓ (⊢ ∾⟜< •GetLine)•_while_(@ ≢ ¯1 ⊑ ⊢) ⟨""⟩
# prepend an r because the robot starts at r
a ← "r" ∾ input
order ← "roygbv"
indices ← order ⊐ a
•Show a‿order‿indices
# diffs of the staggered list of indices
diffs ← (1 ↓ indices) - (¯1 ↓ indices)
•Show diffs
# modulo length of order, but make 0 = 6
mod_diffs ← ( (≠ order) | diffs - 1) + 1
•Show mod_diffs
+´mod_diffs
