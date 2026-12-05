-- day01.fut: product of the 3 most common values
-- run (from repo root):
--   ./hello-futhark/portable/bin/futhark c hello-futhark/day01.fut
--   echo "[$(paste -sd, input/2026/day01inputtest.txt)]" | ./hello-futhark/day01

-- A value together with how often it occurs.
type item = (i64, i64) -- (count, value)

-- The three best entries seen so far, best first.
type top3 = (item, item, item)

-- Placeholder that loses against every real item (real counts are >= 0).
def nothing : item = (-1, -1)
def empty_top3 : top3 = (nothing, nothing, nothing)

-- Higher count wins; ties broken by value so the order is total.
def better ((c1, v1): item) ((c2, v2): item) : bool =
  c1 > c2 || (c1 == c2 && v1 > v2)

-- Insert one item into a sorted top3, dropping whatever falls off the end.
def insert (x: item) ((t1, t2, t3): top3) : top3 =
  if better x t1 then (x, t1, t2)
  else if better x t2 then (t1, x, t2)
  else if better x t3 then (t1, t2, x)
  else (t1, t2, t3)

-- Combine two partial results. This operator is associative and
-- empty_top3 is its neutral element, so `reduce` may split the work
-- into chunks and merge them in any grouping, in parallel.
def merge (a: top3) ((b1, b2, b3): top3) : top3 =
  insert b3 (insert b2 (insert b1 a))

def main (input: []i64) : i64 =
  -- 1. Histogram: counts[v] = how often value v occurs.
  --    Every element bumps its own bucket in parallel.
  let num_buckets = 1 + reduce i64.max 0 input
  let ones = map (\_ -> 1) input
  let counts = reduce_by_index (replicate num_buckets 0) (+) 0 input ones

  -- 2. Turn every bucket into a tiny one-item top3 ...
  let entries = zip counts (indices counts)
  let singletons = map (\e -> (e, nothing, nothing)) entries

  -- 3. ... and merge them all in one parallel reduction.
  let ((_, first), (_, second), (_, third)) = reduce merge empty_top3 singletons

  in first * second * third
