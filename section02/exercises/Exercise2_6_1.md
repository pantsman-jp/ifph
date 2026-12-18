$Distance$ を $Float$ の型シノニムとして定義している場合、
相当性検査演算を独自に定義することはできる。
例えば、次のように定義できる。

```Haskell
type Distance = Float

equalDistance :: Distance -> Distance -> Bool
equalDistance x y = abs (x - y) < 10
```

しかし、これを $Eq$ 型クラスの演算子 (==) として定義することはできない。
$Distance$ は $Float$ と同じ型であり、すでに $Eq \ Float$ のインスタンスが定義されているため、
別の $Eq \ Distance$ インスタンスを定義できないからである。

したがって、独自の演算子として定義することはできるが、
$Eq$ 型クラスの (==) として定義することはできない。
