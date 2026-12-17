class Eq a where
  eq, neq :: a -> a -> Bool
  x `neq` y = not (x `eq` y)
