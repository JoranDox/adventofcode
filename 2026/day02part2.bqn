# AoC 2026 day02 part 2
# use https://bqn.funmaker.moe/ (paste the puzzle input in its input box)


order ← "roygbv"
maximal_order ← 1 ⌽ order
•Show maximal_order
input ← ⊑ 1 ↓ ¯1 ↓ (⊢ ∾⟜< •GetLine)•_while_(@ ≢ ¯1 ⊑ ⊢) ⟨""⟩
•Show input‿order
# for part 2: we add ∨ to sort the indices to maximize the diffs
maximal_indices ← ∨ maximal_order ⊐ input
•Show "max"‿maximal_indices
# for part 2 we need to prepend the r here, so 5 by definition (or len(order) - 1)
indices ← 5 ∾ maximal_indices
# diffs of the staggered list of indices
diffs ← (1 ↓ indices) - (¯1 ↓ indices)
•Show diffs
# modulo length of order, but make 0 = 6
mod_diffs ← ( (≠ order) | diffs - 1) + 1
•Show mod_diffs
+´mod_diffs