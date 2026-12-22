data List a = Nil | Cons a (List a)

instance (Eq a) => Eq [a] where
  [] == [] = True
  [] == _ = False
  _ == [] = False
  (x : xs) == (y : ys) = (x == y) && (xs == ys)

null :: [a] -> Bool
null [] = True
null _ = False
