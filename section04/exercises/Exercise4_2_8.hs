rev2 :: [a] -> [a]
rev2 (x1 : x2 : []) = x2 : x1 : []
rev2 xs = xs
