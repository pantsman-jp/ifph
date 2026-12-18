data Day = Sun | Mon | Tue | Wed | Thu | Fri | Sat deriving (Enum, Show)

dayBefore :: Day -> Day
dayBefore d = toEnum $ (fromEnum d - 1) `mod` 7
