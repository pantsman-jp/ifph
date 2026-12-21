$n$ に関する数学的帰納法で証明する。

加算・乗算の定義は次のとおり。

$$
\begin{aligned}
m + Zero &= m \\
m + Succ \ n &= Succ \  (m + n) \\
\\
m \times Zero &= Zero \\
m \times Succ \ n &= (m \times n) + m
\end{aligned}
$$

## 帰納法の対象

任意の自然数 $k,m$ を固定し、次の命題を考える。

$$
P(n): \quad k \times (m + n) = (k \times m) + (k \times n)
$$

これについて $n$ 上の帰納法を行う。

## $n=Zero$ の場合

示すべきことは $k \times (m + Zero) = (k \times m) + (k \times Zero)$ である。

$$
\begin{aligned}
k \times (m + Zero)
&= k \times m \\
&= (k \times m) + Zero \\
&= (k \times m) + (k \times Zero)
\end{aligned}
$$

したがって成立する。

## $n=Succ \ p$ の場合

帰納法の仮定として $k\times(m+p)=(k\times m)+(k\times p)$ を置く。

示すべきことは、

$$
k \times (m + Succ \ p) = (k \times m) + (k \times Succ \ p)
$$

である。

$$
\begin{aligned}
&k \times (m + Succ \ p) \\
&=k \times Succ \ (m + p) \\
&= (k \times (m + p)) + k \\
&= ((k \times m) + (k \times p)) + k \\
&= (k \times m) + ((k \times p) + k) \\
&= (k \times m) + (k \times Succ \ p) \square
\end{aligned}
$$
