data Day = Sun | Mon | Tue | Wed | Thu | Fri | Sat deriving (Eq, Ord, Enum)

workday :: Day -> Bool
workday d = (Mon <= d) && (d <= Fri)

restday :: Day -> Bool
restday d = (d == Sat) || (d == Sun)

dayAfter :: Day -> Day
dayAfter d = toEnum $ (fromEnum d + 1) `mod` 7
