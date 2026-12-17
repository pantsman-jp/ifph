data Bool' = False' | True'

not' :: Bool' -> Bool'
not' False' = True'
not' True' = False'

(∧), (∨) :: Bool' -> Bool' -> Bool'
False' ∧ _ = False'
True' ∧ x = x
False' ∨ x = x
True' ∨ _ = True'

-- 2.1.1

-- ==
-- eq :: Bool' -> Bool' -> Bool'
-- x `eq'` y = (x `∧` y) `∨` ((not' x) `∧` (not' y))

-- /=
-- neq :: Bool' -> Bool' -> Bool'
-- x `neq'` y = not' (x `eq'` y)

class Eq' a where
  eq, neq :: a -> a -> Bool'

instance Eq' Bool' where
  x `eq` y = (x ∧ y) ∨ ((not' x) ∧ (not' y))
  x `neq` y = not' (x `eq` y)

class (Eq' a) => Ord' a where
  lt, leq, gt, geq :: a -> a -> Bool'
  x `leq` y = (x `lt` y) ∨ (x `eq` y)
  x `geq` y = (x `gt` y) ∨ (x `eq` y)
  x `gt` y = not' (x `leq` y)

instance Ord' Bool' where
  False' `lt` False' = False'
  False' `lt` True' = True'
  True' `lt` False' = False'
  True' `lt` True' = False'

-- 2.1.2

leapyear :: Int -> Bool
leapyear y = (y `mod` 4 == 0) && (y `mod` 100 /= 0 || y `mod` 400 == 0)

-- 2.1.3

data Triangle = Failure | Isosceles | Equilateral | Scalene

analyse :: (Int, Int, Int) -> Triangle
analyse (x, y, z)
  | x + y <= z = Failure
  | x == z = Equilateral
  | (x == y) || (y == z) = Isosceles
  | otherwise = Scalene
