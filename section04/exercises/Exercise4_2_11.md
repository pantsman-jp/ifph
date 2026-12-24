$$
\forall xs\in FiniteList,\ \forall m,n \in \mathbb{N}, \quad (drop\ m\ xs)\ !!\ n = xs\ !!\ (m + n)
$$

を示す。

有限リスト $xs$ の長さを $k$ とする。

### $m+n<k$ の場合

$xs$ の $m+n$ 番目の要素（0-indexed）を $x_{m+n}$ とすると、

$$
\begin{aligned}
(drop\ m\ xs)\ !!\ n
&=x_{m+n}\\
&=xs\ !!\ (m+n)
\end{aligned}
$$

となる。

### $m+n\geq k$ の場合

右辺は範囲外参照となるため、

$$
xs\ !!\ (m+n)=\bot
$$

である。

また、 $drop\ m\ xs$ の長さは

$$
\max(k-m,0)
$$

なので、 $m+n\geq k$ ならば左辺も範囲外参照となり、

$$
(drop\ m\ xs)\ !!\ n=\bot
$$

である。

以上より、いずれの場合も等式が成立する。 $\square$
