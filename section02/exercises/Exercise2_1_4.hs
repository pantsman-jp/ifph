data Triangle = Failure | Isosceles | Equilateral | Scalene

analyse :: (Int, Int, Int) -> Triangle
analyse (x, y, z)
  | failure = Failure
  | equilateral = Equilateral
  | isosceles = Isosceles
  | scalene = Scalene
  where
    failure = (x <= 0) || (y <= 0) || (z <= 0) || (x + y <= z) || (x + z <= y) || (y + z <= x)
    equilateral = valid && (x == y) && (y == z)
    isosceles = valid && ((x == y) || (y == z) || (z == x)) && not (x == y && y == z)
    scalene = valid && (x /= y) && (y /= z) && (z /= x)
    valid = not failure
