import Prelude hiding (reverse)

data Direction = North | East | South | West deriving (Enum, Show)

reverse :: Direction -> Direction
reverse d = toEnum $ (fromEnum d + 2) `mod` 4
