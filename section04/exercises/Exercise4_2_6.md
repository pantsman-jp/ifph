## 1. 全ての無限リスト $xs$ について $reverse\ xs=\bot$ を示す

$reverse$ の定義は次のとおり。

```Haskell
reverse :: [a] -> [a]
reverse [] = []
reverse (x:xs) = reverse xs ++ [x]
```

また、リスト連結 ++ は次のように定義される。

```Haskell
(++) :: [a] -> [a] -> [a]
[] ++ ys = ys
(x:xs) ++ ys = x : (xs ++ ys)
```

任意の無限リスト $xs$ を考える。

無限リストは末尾を持たないため、 $reverse$ の基底ケースである $reverse [\ ] = [\ ]$ に到達しない。

実際、次のように展開できる。

$$
\begin{aligned}
reverse\ (x_1:x_2:x_3:\cdots)
&= reverse\ (x_2:x_3:\cdots) \text{ ++ } [x_1]\\
&= (reverse\ (x_3:x_4:\cdots) \text{ ++ } [x_2]) \text{ ++ } [x_1]\\
&= \cdots
\end{aligned}
$$

++ が結果のリストの先頭を生成するには、左辺のリストの先頭コンストラクタを評価する必要がある。
しかし、その評価にはさらに $reverse$ の評価が必要となり、無限に続く。

したがって、有限回の計算では結果の先頭コンストラクタを得られない。

$$
reverse\ xs=\bot \qquad \square
$$

## 2. 全ての無限リスト $xs$ について $init\ xs=\bot$ を示す

仮定より、

$$
init = reverse \cdot tail \cdot reverse
$$

である。

任意の無限リスト $xs$ について、1より

$$
reverse\ xs=\bot
$$

が成立する。

したがって、

$$
\begin{aligned}
init\ xs
&=(reverse \cdot tail \cdot reverse)\ xs\\
&=reverse\ (tail\ (reverse\ xs))\\
&=reverse\ (tail\ \bot)\\
&=reverse\ \bot\\
&=\bot
\end{aligned}
$$

となる。

ここで、

$$
tail\ \bot=\bot
$$

および

$$
reverse\ \bot=\bot
$$

を用いた。

以上より、

$$
\forall xs\in InfiniteList,\quad init\ xs=\bot
$$

が示された。 $\square$
