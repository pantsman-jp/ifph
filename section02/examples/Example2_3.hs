data Day = Sun | Mon | Tue | Wed | Thu | Fri | Sat deriving (Eq, Ord, Enum)

dayAfter :: Day -> Day
dayAfter d = toEnum $ (fromEnum d + 1) `mod` 7
