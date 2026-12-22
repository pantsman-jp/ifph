until' :: (a -> Bool) -> (a -> a) -> a -> a
until' p f x = if p x then x else until' p f (f x)

floor :: Float -> Integer
floor x = searchFrom 0
  where
    searchFrom = decrease . upper . lower
    lower = until' ((<= x) . fromIntegral) decrease
    upper = until' ((> x) . fromIntegral) increase
    decrease n = n - 1
    increase n = n + 1

double :: Integer -> Integer
double n = 2 * n

pair :: (a -> b, a -> c) -> a -> (b, c)
pair (f, g) x = (f x, g x)

cross :: (a -> b, c -> d) -> (a, c) -> (b, d)
cross (f, g) = pair (f . fst, g . snd)

floor' :: Float -> Integer
floor' x = searchFrom (-1, 1)
  where
    searchFrom = fst . middle . cross (lower, upper)
    lower = until' ((<= x) . fromIntegral) double
    upper = until' ((> x) . fromIntegral) double
    middle = until' done improve
    done (m, n) = (m + 1 == n)
    improve (m, n) = if fromIntegral p <= x then (p, n) else (m, p) where p = (m + n) `div` 2

-- 3.6.1

eps = 0.0001 :: Float

sqrt' :: Float -> Float
sqrt' x = until' done improve x
  where
    done y = abs (y * y - x) < eps
    improve y = (y + x / y) / 2
