$square \  infinity$ の評価が停止しないことを示す。

$square$ および $infinity$ が以下のように定義されているとする。

```Haskell
square :: (Num a) => a -> a
square x = x * x

infinity :: Integer
infinity = infinity + 1
```

$infinity$ には基底となる値がなく、 $infinity$ の値を求めようとすると、
再び $infinity + 1$ を評価する必要がある。

したがって、

$$
\begin{aligned}
square \ infinity
&= infinity * infinity \\
&= (infinity + 1) * (infinity + 1) \\
&= \cdots
\end{aligned}
$$

となり、`*` の計算に必要な $infinity$ の値を求める段階で再帰が止まらなくなる。

故に $square \  infinity$ の評価は停止しない。 $\blacksquare$
