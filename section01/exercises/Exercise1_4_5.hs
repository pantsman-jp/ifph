-- (Integer -> Integer) -> Integer
applyAtZero :: (Integer -> Integer) -> Integer
applyAtZero f = f 0

-- (Integer -> Integer) -> (Integer -> Integer)
twice :: (Integer -> Integer) -> (Integer -> Integer)
twice f x = f $ f x
