求める関数 $swap$ は、タプルの第1要素と第2要素を入れ替える関数である。

$$
\begin{aligned}
swap &:: (\alpha,\beta) \to (\beta,\alpha) \\
swap\ (x, y) &= (y, x)
\end{aligned}
$$

$flip \ (curry \ f) = curry \ (f \cdot swap)$ の成立を確認する。

左辺は、

$$
\begin{aligned}
&flip \ (curry \ f)\ x \ y \\
&= curry \ f \ y \ x \\
&= f \ (y, x)
\end{aligned}
$$

右辺は、関数合成の定義より、

$$
\begin{aligned}
&curry \ (f \cdot swap) \ x \ y \\
&= (f \cdot swap) \ (x, y) \\
&= f \ (swap \ (x, y)) \\
&= f \ (y, x)
\end{aligned}
$$

したがって、両辺は一致する。
