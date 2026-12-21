$Succ \ Zero$ が $\times$ に関して左単位元であることを証明する。
すなわち、 $Succ \ Zero \times n = n$ であることを証明する。

参照の便宜のために $\times$ および $+$ の定義を掲載しておく。

$$
\begin{aligned}
&m \times Zero &= Zero \\
&m \times Succ \ n = (m \times n) + m \\
\\
&m + Zero &= m \\
&m + Succ \ n &= Succ \ (m+n)
\end{aligned}
$$

証明：

証明は $n$ 上の帰納法で行う。帰納法の仮定としては以下を使う。

$$
Succ \ Zero \times n = n
$$

$n = Zero$ の場合：

$Succ \ Zero \times Zero = Zero$ を示す必要があるが、
これは $\times$ を定義する1つめの等式により直ちに導かれる。

$n = Succ \ k$ の場合：

$$
\begin{aligned}
&Succ \ Zero \times Succ \ k \\
&=(Succ \ Zero \times k) + Succ \ Zero \quad &(\times \  \text{の2つめの等式}) \\
&= k + Succ \ Zero \quad &(\text{帰納法の仮定}) \\
&= Succ \ (k + Zero) \quad &(+ \ \text{の2つめの定義}) \\
&= Succ \ k \quad &(+ \ \text{の1つめの定義})
\end{aligned}
$$

$\square$
