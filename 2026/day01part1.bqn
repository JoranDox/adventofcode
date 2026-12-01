# AoC 2026 day01 part 1
# use https://bqn.funmaker.moe/ (paste the puzzle input in its input box)

#a ← 3‿5‿8‿3‿5‿5‿5‿2
# magic to parse the input, idk, idc
a ← •ParseFloat¨ 1 ↓ ¯1 ↓ (⊢ ∾⟜< •GetLine)•_while_(@ ≢ ¯1 ⊑ ⊢) ⟨""⟩

•Show a
keys ← (⍷ a) # all unique keys
•Show "keys" ‿keys
indices ← (⊐ a) # the indices
•Show "indices"‿indices
values ← (/⁼ ⊐ a) #
•Show "values" ‿values
order ← ⍒ values
•Show order
o_keys ← order ⊏ keys
•Show o_keys
o_values ← order ⊏ values
•Show o_values
# take 3
first3 ← 3 ↑ o_keys
mult ← ×´ first3
mult