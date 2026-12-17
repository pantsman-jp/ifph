1章1節にて定義された $delta :: (Float, Float, Float) \to Float$ をカリー化すると、
$delta$ の型は $Float \to Float \to Float \to Float$ となる。
明示的には $Float \to (Float \to (Float \to Float))$ である。
