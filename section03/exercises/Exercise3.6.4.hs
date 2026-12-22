eps = 0.0001 :: Float

sqrt' :: Float -> Float
sqrt' 0 = 0
sqrt' x = snd (until done step (x, improve x))
  where
    done (y, y') = abs (y - y') < eps * abs y
    step (y, y') = (y', improve y')
    improve y = (y + x / y) / 2

-- どちらのテストが優れているかは、何を基準にするかによる。
-- 結果の精度を重視するならば、元の残差による判定の方が適切。
-- なぜならば、新しい判定条件は収束に近づくと、
-- 元の判定条件に比べて残差の許容範囲が約2倍になるため。
