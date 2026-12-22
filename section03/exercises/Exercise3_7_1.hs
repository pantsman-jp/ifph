type Cbool a = a -> a -> a

true, false :: Cbool a
true x _ = x
false _ y = y

type Cnum a = (a -> a) -> (a -> a)

isZero :: Cnum (Cbool a) -> Cbool a
isZero n = n (const false) true
