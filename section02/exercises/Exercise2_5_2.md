任意の $Either$ 型の値に対して両辺の値が等しいことを示す。

まず、型を次のように置く。

$$
\begin{aligned}
f &:: \gamma \to \varepsilon & g &:: \delta \to \varepsilon\\
h &:: \alpha \to \gamma & k &:: \beta \to \delta
\end{aligned}
$$

任意の $z \in Either \ \alpha \ \beta$ に対して、
$z$ は $Left \ x$ または $Right \ y$ のいずれかである。

## $(1)$ $z = Left \ x$ の場合

左辺を展開すると、

$$
\begin{aligned}
case \ (f, g) \cdot plus \ (h, k)) \ (Left \ x)
&= case \ (f, g) \ (plus \ (h, k) \ (Left \ x)) \\
&= case \ (f,g)\ (Left \ (h \ x)) \\
&= f\ (h \ x) \\
&= (f \cdot h) \ x \\
&= case \ (f \cdot h,g \cdot k) \ (Left \ x)
\end{aligned}
$$

## $(2)$ $z = Right \ y$ の場合

同様に、左辺を展開すると、

$$
\begin{aligned}
(case \ (f, g) \cdot plus \ (h, k))\ (Right \ y)
&= case \ (f, g)\ (plus \ (h, k)\ (Right \ y)) \\
&= case \ (f, g) \ (Right \ (k \ y)) \\
&= g \ (k \ y) \\
&= (g \cdot k) \ y \\
&= case \ (f \cdot h, g \cdot k) \ (Right \ y)
\end{aligned}
$$

---

したがって、任意の入力 $z$ に対して両辺の値が等しいので、関数の外延性より、

$$
case \ (f, g) \cdot plus \ (h, k)=case \ (f \cdot h, g \cdot k)
$$

が成り立つ。 $\blacksquare$
