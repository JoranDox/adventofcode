# AoC 2026 day03 part 1
# use https://bqn.funmaker.moe/ (paste the puzzle input in its input box)

# grid input today
lines ← 1 ↓ ¯1 ↓ (⊢ ∾⟜< •GetLine)•_while_(@ ≢ ¯1 ⊑ ⊢) ⟨""⟩
grid ← > lines
•Show grid

# this makes all 3x3 windows over the grid
w ← 3‿3 ↕ grid

# this takes the corners (column 0 and -1, then row 0 and -1, or vice-versa, doesn't matter)
Corners ← {⟨0‿¯1, 0‿¯1⟩ ⊏ 𝕩}

# this then shows a list of 2x2 matrices, being all the corners of each of the windows
Corners⎉2 w

# this gives the size of the grid, ⟨ 5 5 ⟩ in the example
≢grid

# this is ⟨ 0 1 2 3 4 ⟩
↕ 5
# this is that same but +2, i.e. ⟨ 2 3 4 5 6 ⟩, so that's the start,count paradigm to build a range
2 + ↕ 5
# but that's too long so we start by subtracting another 1 from the size of the grid, so this gives what we want: ⟨ 2 3 4 5 ⟩
2 + ↕ 5 - 1

# to have the grid's minimal size we map a floor over it, which with multiple arguments is treated as min: this is 5
griddim ← ⌊´≢grid
# so this is 2..gridsize
allsizes ← 2 + ↕ griddim  - 1

# {} makes a function where 𝕩 is the argument, this makes ⟨ 3 3 ⟩
{𝕩‿𝕩} 3
#this is the same as the 3‿3 window from above
{𝕩‿𝕩 ↕ grid} 3
# then applying not one but a list of things is with ¨, this gives ⟨ ⟨ 2 2 ⟩ ⟨ 3 3 ⟩ ⟩
{𝕩‿𝕩} ¨ 2‿3
# so this gives us all windows over the grid
{𝕩‿𝕩 ↕ grid} ¨ allsizes
#•Show {𝕩‿𝕩 ↕ grid} ¨ allsizes
# and this is the number of dimensions of that (4)
•Show ≢ {𝕩‿𝕩 ↕ grid} ¨ allsizes
# and then these are the sized of the underlying things which is
# ⟨ ⟨ 4 4 2 2 ⟩ ⟨ 3 3 3 3 ⟩ ⟨ 2 2 4 4 ⟩ ⟨ 1 1 5 5 ⟩ ⟩
•Show ≢¨ {𝕩‿𝕩 ↕ grid} ¨ allsizes

# then we have this smiley ⎉ which makes a function like Corners apply to only the last n dimensions of a multidimensional array, so our array of all windows over the grid looks like this size
# ⟨ ⟨ 4 4 2 2 ⟩ ⟨ 3 3 2 2 ⟩ ⟨ 2 2 2 2 ⟩ ⟨ 1 1 2 2 ⟩ ⟩
•Show ≢¨{Corners⎉2 𝕩‿𝕩 ↕ grid} ¨ allsizes

# to combine, we have the corners of all windows
allcorners ← {Corners⎉2 𝕩‿𝕩 ↕ grid} ¨ allsizes

# so then we want to check if all corners are '#', this turns it into booleand
'#' = allcorners

# ⥊ flattens a 2d array into a list so this gives ⟨ 1 2 3 4 ⟩
testgrid ← > (1‿2)‿(3‿4)
⥊testgrid
# since we're checking whether all four corners are #, we need to sum over the flattened array of the equals
IsSquare ← { 4 = +´ '#' = ⥊𝕩 }
testgridsquare ← > ('#'‿'#')‿('#'‿'#')
testgridnotsquare ← > ('#'‿'#')‿('#'‿'.')
(IsSquare testgridsquare)‿(IsSquare testgridnotsquare) # 1‿0

# another way to make 2d arrays:
testanothergrid ← [1‿2,3‿4]
testgrid ≡ testanothergrid

# so we map the issquare over the lowest 2 dimensions of every list of corners in allcorners
allsquares ← IsSquare⎉2 ¨ allcorners

# this gives e.g.
#┌─
#· ┌─          ┌─        ┌─      ┌─
#  ╵ 0 0 0 0   ╵ 1 0 1   ╵ 0 0   ╵ 1
#    0 0 0 0     0 0 0     0 0       ┘
#    0 0 0 0     1 0 1         ┘
#    0 0 0 0           ┘
#            ┘
#                                      ┘
# for input
#  #.#.#
#  .....
#  #.#.#
#  .....
#  #.#.#



# and then finally we need to sum all this
# flatten to a list of a list of 0s and 1s
⥊¨allsquares
# and apply the sum over each of those lists, mapped to the upper level array
(+´¨ (⥊¨allsquares))
# then sum that
+´(+´¨ (⥊¨allsquares))


# this works but is too slow, back to the drawing board
# attempt 2:


# AoC 2026 day03 part 1
# use https://bqn.funmaker.moe/ (paste the puzzle input in its input box)

# grid input today
lines ← 1 ↓ ¯1 ↓ (⊢ ∾⟜< •GetLine)•_while_(@ ≢ ¯1 ⊑ ⊢) ⟨""⟩
grid ← > lines
# make it a grid of 1s and 0s instead
ones ← '#' = grid

# copy allsizes from above
allsizes ← 2 + ↕ (⌊´≢grid) - 1

# instead of building all of the bazillion windows and then cutting that back down to get the corners,
# let's just do the same trick with pairing two arrays by dropping from the front and the back, just in 2d:
CountSize ← {
  # we start with a scalar that gives the dimension in 𝕩
  d ← 𝕩 - 1
  # topleft is the ones grid but dropping dimension * 1 from bottom and right (so dropping -d,-d columns, with negative counting from the end)
  topleft ← (d × ¯1‿¯1) ↓ ones
  # or bottomleft, idk, idc, doesn't matter really
  topright ← (d × 1‿¯1) ↓ ones
  bottomleft ← (d × ¯1‿1) ↓ ones
  bottomright ← (d × 1‿1) ↓ ones
  # then we "and" these by same index, so we're stacking these slices on top of each other and seeing which stacked columns have only 1s
  stack ← topleft ∧ topright ∧ bottomleft ∧ bottomright
  # then flatten and sum is the return value
  +´ ⥊ stack
}

+´ CountSize¨ allsizes