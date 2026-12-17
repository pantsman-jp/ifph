$$
\begin{aligned}
f &:: Integer \to Integer \\
g &:: Integer \to (Integer \to Integer)
\end{aligned}
$$

に対して、 $h$ を以下のように定義したとき、 $h$ の型は以下のようになる。

$$
\begin{aligned}
h &:: Integer \to Integer \to Integer \\
h \ x \ y &= f \ (g \ x \ y)
\end{aligned}
$$

次に、以下の表明を考える。

$$
\begin{aligned}
&(1) \quad h &= f \cdot g \\
&(2) \quad h \ x &= f \cdot (g \ x) \\
&(3) \quad h \ x \ y &= (f \cdot g) \ x \ y
\end{aligned}
$$

このうち、正しいものは $(2)$ である。

理由を述べておく。

$(1)$ は誤りである。 $f \cdot g$ が定義できないためである。
関数合成では、右側の関数の返り値の型と左側の関数の引数の型が一致する必要がある。
しかし、 $g$ の返り値は $Integer \to Integer$ 型である一方、
$f$ の引数は $Integer$ 型であるため、一致しない。

$(2)$ は正しい。実際、

$$
\begin{aligned}
f &:: Integer \to Integer\\
g\ x &:: Integer \to Integer
\end{aligned}
$$

であるから、 $f \cdot (g \ x)$ は型の整合する関数合成である。
また、両辺の型は $Integer \to Integer$ で一致する。

$(3)$ は誤りである。関数合成 $f \cdot g$ では、 $g$ の返り値の型と $f$ の引数の型が一致する必要がある。
しかし、

$$
\begin{aligned}
g &:: Integer \to (Integer \to Integer) \\
f &:: Integer \to Integer
\end{aligned}
$$

であるため、両者の型は一致しない。
