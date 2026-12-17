smaller :: (Integer, Integer) -> Integer
smaller (x, y)
  | x <= y = x
  | x > y = y

signum :: Integer -> Integer
signum x
  | x < 0 = -1
  | x == 0 = 0
  | x > 0 = 1

fact :: Integer -> Integer
fact n
  | n < 0 = error "negative argument to fact"
  | n == 0 = 1
  | n > 0 = n * fact (n - 1)
