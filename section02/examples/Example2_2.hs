import Data.Char (chr, ord)

isDigit, isLower, isUpper :: Char -> Bool
isDigit c = ('0' <= c) && (c <= '9')
isLower c = ('a' <= c) && (c <= 'z')
isUpper c = ('A' <= c) && (c <= 'Z')

capitalise :: Char -> Char
capitalise c = if isLower c then chr (offset + ord c) else c
  where
    offset = ord 'A' - ord 'a'
