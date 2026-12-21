証明：

任意の自然数 $m, n, p$ について $(m + n) + p = m + (n + p)$ を示す。

参照の簡単のために $+$ の定義を掲載しておく。

$$
\begin{aligned}
&m + Zero &= m \\
&m + Succ \ n &= Succ \ (m + n)
\end{aligned}
$$

証明は $p$ 上の帰納法による。帰納法の仮定には $(m + n) + p = m + (n + p)$ を用いる。

## $p = \bot$ の場合

左辺は

$$
(m + n) + \bot = \bot
$$

であり、右辺は

$$
\begin{aligned}
m + (n + \bot)
&= m + \bot \\
&= \bot
\end{aligned}
$$

であるから従う。

## $p = Zero$ の場合

$$
\begin{aligned}
m + (n + Zero)
&= m + n \\
&= m + (n + Zero)
\end{aligned}
$$

より従う。

## $p = Succ \ k$ の場合

左辺については、

$$
\begin{aligned}
(m + n) + Succ \ k
&= Succ \ ((m + n) + k) \\
&= Succ \ (m + (n + k))
\end{aligned}
$$

一方、右辺については、

$$
\begin{aligned}
m + (n + Succ \ k)
&= m + Succ \ (n + k) \\
&=Succ \ (m + (n + k))
\end{aligned}
$$

となり、従う。 $\square$
