showDate :: (Int, Int, Int) -> String
showDate (d, m, y) = show d ++ suffix d ++ " " ++ month m ++ ", " ++ show y

suffix :: Int -> String
suffix d
  | d `mod` 100 `elem` [11, 12, 13] = "th"
  | d `mod` 10 == 1 = "st"
  | d `mod` 10 == 2 = "nd"
  | d `mod` 10 == 3 = "rd"
  | otherwise = "th"

month :: Int -> String
month m =
  [ "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December"
  ]
    !! (m - 1)
