## 各簡約規則適用後の式の大きさの証明

式の大きさが、5つの簡約規則のいずれを適用しても必ず減少することを示す。

簡約規則は次の5つである。

$$
\begin{aligned}
&(1) \quad succ(pred(e)) = e \\
&(2) \quad pred(succ(e)) = e \\
&(3) \quad add(zero, e_2) = e_2 \\
&(4) \quad add(succ(e_1), e_2) = succ(add(e_1, e_2)) \\
&(5) \quad add(pred(e_1), e_2) = pred(add(e_1, e_2))
\end{aligned}
$$

ここで、

$$
n=\operatorname{size}(e),\quad
a=\operatorname{size}(e_1),\quad
b=\operatorname{size}(e_2)
$$

とおく。

### 規則 $(1), (2)$ について

$$
\begin{aligned}
size(succ(pred(e))
&= 1 + (1 + n) \\
&= n + 2 \\
&> n
&= size(e)
\end{aligned}
$$

規則 (2) についても同様。

### 規則 $(3)$ について

$$
\begin{aligned}
size(add(zero, e_2))
&= 1 + 2(1 + b) \\
&= 2b + 3 \\
&> b
&= size(e_2)
\end{aligned}
$$

### 規則 $(4)$ について

$$
\begin{aligned}
size(add(succ(e_1), e_2))
&=1+2((1+a)+b)\\
&=3+2a+2b
\end{aligned}
$$

一方、簡約後の式の大きさは、

$$
\begin{aligned}
size(succ(add(e_1, e_2)))
&=1+1+2(a+b)\\
&=2+2a+2b
\end{aligned}
$$

したがって $3 + 2a + 2b > 2 + 2a + 2b$ が成立する。

### 規則 $(5)$ について

規則 (4) と同様に、

$$
\begin{aligned}
size(add(pred(e_1), e_2))
&= 3 + 2a + 2b \\
&> 2 + 2a + 2b \\
&= size(pred(add(e_1, e_2)))
\end{aligned}
$$

となる。

以上より、5つの簡約規則のいずれを適用しても、簡約後の式の大きさは簡約前より小さくなる。

## 簡約プロセスが必ず停止することの証明

式の大きさについて、次の性質が成立する。

$$
size(e) \in \mathbb{N}, \quad size(e) \geq 1
$$

これは式の構文規則と大きさの定義から明らか。

また、前節で示したように、簡約を1回適用するたびに式の大きさは真に減少する。

したがって、簡約プロセスでは $n_0 > n_1 > n_2 > \cdots$ という、
正の整数の無限降下列が生じることになる。

しかし、正の整数には無限降下列が存在しない。

よって、どのような式から簡約を開始しても、簡約プロセスは必ず有限回で停止する。
