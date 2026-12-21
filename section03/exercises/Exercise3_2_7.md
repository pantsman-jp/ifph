2つに分けて証明する。

## 1. 任意の疑数 $n$ に対して $P(n)$ が成立すること

証明したい命題を次のように定義する。

$$
P(n): \quad \exists m,\quad n\ominus m=\bot
$$

ここで $\exists$ は「ある値が存在する」ことを表す存在量化記号である。
また $m$ は有限自然数に限定する。

有限自然数とは $Zero$ に $Succ$ を有限回適用して得られる値である。
また、 $\bot$ は未定義値を表し、疑数とは $\bot$ に $Succ$ を有限回適用した値である。例えば、

減算の全域版 $\ominus$ の定義は次のとおりとする。

$$
\begin{aligned}
m &\ominus Zero &= m \\
Zero &\ominus Succ \ n &= Zero \\
Succ \ m &\ominus Succ \ n &= m \ominus n
\end{aligned}
$$

疑数 $n$ に関する数学的帰納法で証明する。

### $n = \bot$ の場合

示すべきことは、 $\exists m, \quad \bot\ominus m = \bot$ である。

ここで $m=Zero$ を選ぶ。

$$
\bot \ominus Zero =\bot
$$

これは減算の第1の定義から導かれる。

したがって、 $P(\bot)$ は成立する。

### $n=Succ\ k$ の場合

帰納法の仮定として、

$$
\exists m,\quad k\ominus m=\bot
$$

を置く。

すなわち、ある有限自然数 $m$ が存在して、 $k\ominus m=\bot$ が成立すると仮定する。

このとき、 $Succ m$ も有限自然数である。そこで、 $Succ\ m$ を選ぶと、

$$
\begin{aligned}
Succ\ k\ominus Succ\ m
&=k\ominus m\\
&=\bot
\end{aligned}
$$

となる。

1行目は減算の第3の定義、2行目は帰納法の仮定による。

したがって、 $P(Succ\ k)$ も成立する。

以上より、数学的帰納法によって、すべての疑数 $n$ に対して $P(n)$ が成立する。

## 2. 任意の有限自然数 $m$ に対して $infinity \ominus m = infinity$ であること

こちらは有限自然数 $m$ に関する数学的帰納法で証明する。

ここで、 $infinity$ は無限値を表し、次の等式を満たすものとする。

$$
infinity = Succ \ infinity
$$

### $m = Zero$ の場合

$$
infinity\ominus Zero = infinity
$$

減算の第1の定義から直ちに成立する。

### $m=Succ \ k$

帰納法の仮定として、

$$
infinity \ominus k = infinity
$$

を置く。

示すべきことは、

$$
infinity \ominus Succ \ k = infinity
$$

である。

$$
\begin{aligned}
infinity \ominus Succ \ k
&= Succ \ infinity \ominus Succ \ k \\
&= infinity \ominus k \\
&= infinity
\end{aligned}
$$

1行目は $infinity = Succ \ infinity$、2行目は減算の第3の定義、3行目は帰納法の仮定による。 $\square$
