$\sqcap$ は、通常の自然数に対して 小さい方を返す演算に対応する。

すなわち、

$$
m \sqcap n = \min(m, n)
$$

である。

# 証明

次の命題を示す。

$$
m \sqcap infinity = m
$$

ここで、無限値は

$$
inifinity = Succ \ inifinity
$$

と定義する。

$m$ に関する帰納法を行う。
ただし、有限値だけでなく $\bot$ や無限値も含む $Nat$ の値を対象する。

## $m = \bot$ の場合

$$
\bot \sqcap inifinity = \bot
$$

$\sqcap$ の定義において、第一引数が未定義値の場合、どの定義式にも適用できないためである。

## $m=Zero$ の場合

$$
Zero \sqcap inifinity = Zero
$$

これは $\sqcap$ の第1の定義から直ちに導かれる。

## $m = Succ \ k$ の場合

帰納法の仮定として、

$$
k \sqcap inifinity = k
$$

を置く。

このとき、

$$
\begin{aligned}
&Succ \ k \sqcap inifinity \\
&= Succ \ k \sqcap Succ \ infinity &&(infinity = Succ \ infinity) \\
&= Succ \ (k \sqcap infinity) &&(\sqcap \text{ の第3の定義}) \\
&= Succ \ k &&(\text{帰納法の仮定})
\end{aligned}
$$

したがって成立する。 $\square$
