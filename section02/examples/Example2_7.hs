data Data = Pair Bool Int

showData :: Data -> String
showData (Pair b n) = if b then "+" ++ show n else "-" ++ show n

putData = putStr . showData
