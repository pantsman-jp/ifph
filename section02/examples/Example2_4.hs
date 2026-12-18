data Pair a b = MkPair a b

undefined :: (a, b)
undefined = undefined

test :: (a, b) -> Bool
test (x, y) = True

pair :: (a -> b, a -> c) -> a -> (b, c)
pair (f, g) x = (f x, g x)

cross :: (a -> b, c -> d) -> (a, c) -> (b, d)
cross (f, g) = pair (f . fst, g . snd)

leq :: (Enum a) => (a, a) -> Bool
leq = leqInt . cross (fromEnum, fromEnum)

pifun :: () -> Float
pifun = 3.14159

roots :: (Float, Float, Float) -> (Float, Float)
roots (a, b, c)
  | a == 0 = error "not quadratic"
  | e < 0 = error "complex roots"
  | otherwise = ((-b - r) / d, (-b + r) / d)
  where
    r = sqrt e
    d = 2 * a
    e = b * b - 4 * a * c

instance (Eq a, Eq b) => Eq (a, b) where
  (x, y) == (u, v) = (x == u) && (y == v)

instance (Ord a, Ord b) => Ord (a, b) where
  (x, y) < (u, v) = (x < u) || ((x == u) && y < v)
