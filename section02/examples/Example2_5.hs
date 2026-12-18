either' :: (a -> c, b -> c) -> Either a b -> c
either' (f, _) (Left x) = f x
either' (_, g) (Right y) = g y

plus :: (a -> c, b -> d) -> Either a b -> Either c d
plus (f, g) = either' (Left . f, Right . g)
