data Rational' = Rat !Integer !Integer

mkRat :: (Integer, Integer) -> Rational'
mkRat (x, y) = Rat (u `div` d) (v `div` d)
  where
    u = (signum y) * x
    v = abs y
    d = gcd u v

instance Eq Rational' where
  Rat x y == Rat u v = (x * v) == (y * u)

instance Ord Rational' where
  Rat x y < Rat u v = (x * v) < (y * u)

showRat (Rat x y) = if y == 1 then show x else show x ++ "/" ++ show y

instance Num Rational' where
  Rat x y + Rat u v = mkRat (x * v + u * y, y * v)
  Rat x y - Rat u v = mkRat (x * v - u * y, y * v)
  Rat x y * Rat u v = mkRat (x * u, y * v)
  negate (Rat x y) = mkRat (-x, y)
  abs (Rat x y) = mkRat (abs x, y)
  signum (Rat x y) = mkRat (signum x, y)
  fromInteger x = mkRat (x, 1)

gcd' :: (Integer, Integer) -> Integer
gcd' (x, y) = if y == 0 then x else gcd' (y, x `mod` y)

instance Fractional Rational' where
  fromRational = id
  Rat x y / Rat u v
    | u < 0 = mkRat (-x * v, -y * u)
    | u == 0 = error "division by 0"
    | u > 0 = mkRat (x * v, y * u)
