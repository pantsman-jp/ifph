square :: Integer -> Integer
square x = x * x

main = print $ map (map square) [[1, 2], [3, 4, 5]]

-- [[1,4],[9,16,25]]
