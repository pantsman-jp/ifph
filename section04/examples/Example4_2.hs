-- 4.2.1
(++) :: [a] -> [a] -> [a]
[] ++ ys = ys
(x : xs) ++ ys = x : (xs ++ ys)

from :: (Integral a) => a -> [a]
from n = n : from (n + 1)

-- 4.2.2
concat :: [[a]] -> [a]
concat [] = []
concat (xs : xss) = xs ++ concat xss

-- 4.2.3
reverse :: [a] -> [a]
reverse [] = []
reverse (x : xs) = reverse xs ++ [x]

-- 4.2.4
length :: [a] -> Int
length [] = 0
length (x : xs) = 1 + lenght xs

-- 4.2.5
head :: [a] -> a
head (x : xs) = x

tail :: [a] -> [a]
tail (x : xs) = xs

last :: [a] -> a
-- last = head . reverse
last (x : xs) = if null xs then x else last xs

init :: [a] -> [a]
-- init = reverse . tail . reverse
init (x : xs) = if null xs then [] else x : init xs

-- 4.2.6
take :: Int -> [a] -> [a]
take 0 _ = []
take _ [] = []
take n (x : xs) = x : take (n - 1) xs

drop :: Int -> [a] -> [a]
drop 0 xs = xs
drop _ [] = []
drop n (x : xs) = drop (n - 1) xs

take' :: Int -> [a] -> [a]
take' _ [] = []
take' 0 _ = []
take' n (x : xs) = x : take' (n - 1) xs

take'' :: Int -> [a] -> [a]
take'' 0 _ = []
take'' _ [] = []
take'' n (x : xs) = x : take' (n - 1) xs

-- 4.2.7
(!!) :: [a] -> Int -> a
(x : xs) !! 0 = x
(x : xs) !! n = xs !! (n - 1)
