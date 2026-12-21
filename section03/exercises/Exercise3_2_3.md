次の法則を証明する。

$$
x \uparrow (m + n) = (x \uparrow m) \times (x \uparrow n)
$$

ここでは $x, m, n$ は自然数とし、さらに $x=\bot$ の場合も示す。

## 1. 自然数の場合

以下の定義を前提とする。

$$
\begin{aligned}
&m + Zero &= m \\
&m + Succ \ n &= Succ \ (m + n) \\
\\
&m \times Zero &= Zero \\
&m \times Succ \ n &= (m \times n) + m \\
\\
&m \uparrow Zero &= Succ \ Zero\\
&m \uparrow Succ \ n &= (m \uparrow n) \times m
\end{aligned}
$$

証明は $n$ に関する数学的帰納法で行う。

帰納法の仮定：

$$
x \uparrow (m + n) = (x \uparrow m) \times (x \uparrow n)
$$

### $n = Zero$ の場合

$$
\begin{aligned}
x \uparrow (m + Zero) \\
&= x \uparrow m \\
&= (x \uparrow m) \times Succ \ Zero \\
&= (x \uparrow m) \times (x \uparrow Zero)
\end{aligned}
$$

ここでは乗算の右単位元の性質

$$
a \times Succ \ Zero = a
$$

を使用している。

### $n = Succ \ k$ の場合

$$
\begin{aligned}
&x \uparrow (m + Succ \ k) \\
&= x \uparrow Succ \ (m + k) \\
&= (x \uparrow (m + k)) \times x \\
&= ((x \uparrow m) \times (x \uparrow k)) \times x \\
&= (x \uparrow m) \times ((x \uparrow k) \times x) \\
&= (x \uparrow m) \times (x \uparrow Succ \ k)
\end{aligned}
$$

ここでは帰納法の仮定と乗算の結合律を使用している。

以上より、自然数 $x,m,n$ について成立する。

## 2. $x=\bot$ の場合

今度は $x=\bot$ とする。

まず、べき乗の定義から、

$$
\bot \uparrow Zero = Succ \ Zero
$$

である。

また、乗算は第2引数をパターンマッチするため、

$$
a \times \bot = \bot
$$

となる。

したがって、

$$
\begin{aligned}
\bot \uparrow Succ \ k
&= (\bot \uparrow k) \times \bot \\
&= \bot
\end{aligned}
$$

である。

つまり、指数が正のとき、

$$
\bot \uparrow n = \bot \quad (n > 0)
$$

となる。

ここから $m,n$ によって場合分けする。

### 場合1：$m = n = Zero$

$$
\begin{aligned}
\bot \uparrow (Zero + Zero)
&= Succ \ Zero \\
&= Succ \ Zero \times Succ \ Zero \\
&= (\bot \uparrow Zero) \times (\bot \uparrow Zero)
\end{aligned}
$$

### 場合2：$m+n>0,\ n>0$

$$
\begin{aligned}
\bot \uparrow (m + n) &= \bot \\
(\bot \uparrow m) \times (\bot \uparrow n)
&= (\bot \uparrow m) \times \bot \\
&= \bot
\end{aligned}
$$

### 場合3：$m>0,\ n=Zero$

$$
\begin{aligned}
\bot \uparrow (m + Zero) &= \bot \\
(\bot \uparrow m) \times (\bot \uparrow Zero)
&= \bot \times Succ \ Zero \\
&= (\bot \times Zero) + \bot \\
&= Zero + \bot \\
&= \bot
\end{aligned}
$$

以上より、$x=\bot$ の場合も成立する。 $\square$
