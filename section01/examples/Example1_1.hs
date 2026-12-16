square :: (Num a) => a -> a
square x = x * x

smaller :: (Ord a) => (a, a) -> a
smaller (x, y) = if x <= y then x else y

delta :: (Floating a) => (a, a, a) -> a
delta (a, b, c) = sqrt $ square b - 4 * a * c
