## 命題

すべてのリスト $xs$ に対して、

$$
xs \mathbin{+\!\!+} [\ ] = xs
$$

が成り立つ。

## 証明

$take \ n \ xs$ を、リスト $x$ の先頭から最大 $n$ 個の要素を取り出す関数とする。

次の命題 $P(n)$ を考える。

$$
P(n): \quad
\forall xs,\quad
take\ n\ (xs \mathbin{+\!\!+} [\ ])
=
take\ n\ xs
$$

### 1. 基底

$n=0$ のとき、

$$
\begin{aligned}
take\ 0\ (xs \mathbin{+\!\!+} [\ ])
&= [\ ]
\\
&= take\ 0\ xs
\end{aligned}
$$

したがって、$P(0)$ は成り立つ。

### 2. 帰納法の仮定

ある自然数 $n$ に対して、$P(n)$ が成り立つと仮定する。

すなわち、任意の $xs$ に対して、

$$
take\ n\ (xs \mathbin{+\!\!+} [\ ])
=
take\ n\ xs
$$

が成り立つと仮定する。

### 3. 帰納法のステップ

任意の $xs$ について、次の3つの場合に分ける。

**(1) $xs = \bot$ の場合**

$\mathbin{+\!\!+}$ は第1引数を評価する必要があるため、

$$
\bot \mathbin{+\!\!+} [\ ] = \bot
$$

となる。したがって、両辺は等しい。

**(2) $xs = [\ ]$ の場合**

$$
\begin{aligned}
take\ (n+1)\ ([\ ] \mathbin{+\!\!+} [\ ])
&= take\ (n+1)\ [\ ]
\\
&= [\ ]
\end{aligned}
$$

したがって、両辺は等しい。

**(3) $xs = x : ys$ の場合**

$$
\begin{aligned}
&take\ (n+1)\ ((x : ys) \mathbin{+\!\!+} [\ ])
\\
&= take\ (n+1)\ (x : (ys \mathbin{+\!\!+} [\ ]))
\\
&= x : take\ n\ (ys \mathbin{+\!\!+} [\ ])
\\
&= x : take\ n\ ys
\qquad \text{（帰納法の仮定）}
\\
&= take\ (n+1)\ (x : ys)
\end{aligned}
$$

したがって、$P(n+1)$ も成り立つ。

---

以上より、数学的帰納法によって、すべての自然数 $n$ について $P(n)$ が成り立つ。 $\square$
