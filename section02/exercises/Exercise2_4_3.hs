type Date = (Int, Int, Int)

age :: Date -> Date -> Int
age (d, m, y) (bd, bm, by)
  | (m, d) < (bm, bd) = y - by - 1
  | otherwise = y - by
