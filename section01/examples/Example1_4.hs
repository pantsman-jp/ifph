double, double' :: Integer -> Integer
double x = x + x
double' x = 2 * x

smaller :: (Integer, Integer) -> Integer
smaller (x, y) = if x <= y then x else y

smallerc :: Integer -> (Integer -> Integer)
smallerc x y = if x <= y then x else y

plus :: (Integer, Integer) -> Integer
plus (x, y) = x + y

plusc :: Integer -> (Integer -> Integer)
plusc x y = x + y

twice :: (Integer -> Integer) -> (Integer -> Integer)
twice f x = f (f x)

square :: Integer -> Integer
square x = x * x

quad :: Integer -> Integer
quad = twice square
