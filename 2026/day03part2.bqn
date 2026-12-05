# AoC 2026 day03 part 2
# use https://bqn.funmaker.moe/ (paste the puzzle input in its input box)

## starting from part 1, we


# grid input today
lines ← 1 ↓ ¯1 ↓ (⊢ ∾⟜< •GetLine)•_while_(@ ≢ ¯1 ⊑ ⊢) ⟨""⟩
grid ← > lines
# make it a grid of 1s and 0s instead
ones ← '#' = grid

# copy allsizes from above
allsizes ← 2 + ↕ (⌊´≢grid) - 1


CountSize ← {
  d ← 𝕩 - 1
  # this time we also need a second loop to rotate over 0..d
  rotations ← 0 + ↕ d
  NestedCountSize ← {
    r ← 𝕩
    # topleft is the ones grid but dropping dimension * 1 from bottom and right (so dropping -d,-d columns, with negative counting from the end)
    # the variant with rotation means we're also shifting this 1 column to the right for each rotation, so we're now dropping more
    topleft     ← 0‿r ↓ (-(d‿(d-r))) ↓ ones
    topright    ← r‿d ↓ (-((d-r)‿0)) ↓ ones
    bottomleft  ← (d-r)‿0 ↓ (-(r‿d)) ↓ ones
    bottomright ← d‿(d-r) ↓ 0‿(0-r) ↓ ones
    # then we "and" these by same index, so we're stacking these slices on top of each other and seeing which stacked columns have only 1s
    stack ← topleft ∧ topright ∧ bottomleft ∧ bottomright
    # then flatten and sum is the return value
    +´ ⥊ stack
  }
  +´ NestedCountSize¨ rotations
}

+´ CountSize¨ allsizes
