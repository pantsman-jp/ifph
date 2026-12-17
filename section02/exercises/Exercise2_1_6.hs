data Triangle = Failure | Isosceles | Equilateral | Scalene

instance Eq Triangle where
  Failure == Failure = True
  Isosceles == Isosceles = True
  Equilateral == Equilateral = True
  Scalene == Scalene = True
  _ == _ = False

instance Ord Triangle where
  Failure <= _ = True
  _ <= Failure = False
  Isosceles <= _ = True
  _ <= Isosceles = False
  Equilateral <= _ = True
  _ <= Equilateral = False
  Scalene <= Scalene = True

-- Eq: 5 equations
-- Ord: 7 equations
-- Total: 12 equations
