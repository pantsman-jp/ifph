type Cbool a = a -> a -> a

true, false :: Cbool a
true x y = x
false x y = y

not :: Cbool (Cbool a) -> Cbool a
not x = x false true

and, or :: Cbool (Cbool a) -> Cbool a -> Cbool a
and x y = x y false
or x y = x true y

zero, one, two :: (a -> a) -> a -> a
zero f = id
one f = f
two f = f . f

type Cnum a = (a -> a) -> (a -> a)

succ :: Cnum a -> Cnum a
succ cn f = f . cn f

-- church :: Int -> Cnum Int
-- church = foldn succ zero

natural :: Cnum Int -> Int
natural cn = cn (+ 1) 0

plus1 :: Cnum a -> Cnum a -> Cnum a
plus1 cn dn f = cn f . dn f

-- plus2 :: Cnum (Cnum a) -> Cnum a -> Cnum a
-- plus2 cn = cn succ

times1 :: Cnum a -> Cnum a -> Cnum a
times1 cn dn = cn . dn

times2 :: Cnum (Cnum a) -> Cnum a -> Cnum (a -> a)
times2 cn = cn . plus1

arrow1 cn = cn . times1

arrow2 cn dn = cn dn
