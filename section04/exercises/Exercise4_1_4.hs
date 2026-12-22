data Liste a = Nil' | Snoc (Liste a) a

head :: [a] -> a
head (x : _) = x

head' :: Liste a -> a
head' (Snoc Nil' x) = x
head' (Snoc xs x) = head' xs

convert :: Liste a -> [a]
convert Nil' = []
convert (Snoc xs x) = convert xs ++ [x]
