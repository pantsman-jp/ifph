sort3 :: (Ord a) => (a, a, a) -> (a, a, a)
sort3 (x, y, z)
  | (x <= y) && (y <= z) = (x, y, z)
  | (x <= z) && (z <= y) = (x, z, y)
  | (y <= x) && (x <= z) = (y, x, z)
  | (y <= z) && (z <= x) = (y, z, x)
  | (z <= x) && (x <= y) = (z, x, y)
  | otherwise = (z, y, x)

data Triangle = Failure | Isosceles | Equilateral | Scalene

analyse' :: (Int, Int, Int) -> Triangle
analyse' (x, y, z) = classify (sort3 (x, y, z))
  where
    classify (x, y, z)
      | (x <= 0) || (x + y <= z) = Failure
      | x == z = Equilateral
      | (x == y) || (y == z) = Isosceles
      | otherwise = Scalene
