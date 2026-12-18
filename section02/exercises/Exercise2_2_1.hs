import Data.Char (chr, ord)

isLower, isUpper :: Char -> Bool
isLower c = 'a' <= c && c <= 'z'
isUpper c = 'A' <= c && c <= 'Z'

nextletFrom :: Char -> Char -> Char
nextletFrom base c = chr $ ord base + (ord c - ord base + 1) `mod` 26

nextlet :: Char -> Char
nextlet c = if isLower c then nextletFrom 'a' c else nextletFrom 'A' c
