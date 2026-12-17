$uncurry$ を次のように定義する。

$$
\begin{aligned}
uncurry &:: (a \to b \to c) \to (a, b) \to c \\
uncurry \ f \ (x, y) &= f \ x \ y
\end{aligned}
$$

任意の $x, y$ について次を示す。

$$
\begin{aligned}
&(1) \quad curry \ (uncurry \ f) \ x \ y &= f \ x \ y \\
&(2) \quad uncurry \ (curry \ f) \ (x,y) &= f \ (x,y)
\end{aligned}
$$

### $(1)$ の証明

$curry$ の定義は以下のようになっている。

$$
\begin{aligned}
curry &:: ((a,b) \to c) \to a \to b \to c \\
curry \ f \ x \ y &= f \ (x,y)
\end{aligned}
$$

$curry$ の定義と $uncurry$ の定義を順に適用すると、

$$
\begin{aligned}
curry\ (uncurry\ f)\ x\ y
&= uncurry\ f\ (x,y)\\
&= f\ x\ y
\end{aligned}
$$

となる。したがって、成立する。 $\blacksquare$

### $(2)$ の証明

$(1)$ の証明と同様に、定義を順に適用すると、

$$
\begin{aligned}
uncurry\ (curry\ f)\ (x,y)
&= curry\ f\ x\ y\\
&= f\ (x,y)
\end{aligned}
$$

となる。したがって、成立する。 $\blacksquare$
