import Data.Char (ord)

digitval :: Char -> Int
digitval c = ord c - ord '0'
