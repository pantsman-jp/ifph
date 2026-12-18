任意の $(x, y)$ に対して両辺の値が等しいことを示す。

まず、型を次のように置く。

$$
\begin{aligned}
f &:: \alpha \to \beta & g &:: \gamma \to \delta\\
h &:: \epsilon \to \alpha & k &:: \zeta \to \gamma
\end{aligned}
$$

任意の $(x, y) \in (\epsilon, \zeta)$ に対して、左辺を展開すると、

$$
\begin{aligned}
(cross \ (f, g) \cdot cross \ (h, k)) \ (x, y)
&= cross \ (f, g) (cross \ (h, k) \ (x, y)) \\
&= cross \ (f, g)(h \ x, k \ y) \\
&= (f \cdot h \ x, g \cdot k \ y) \\
&= cross \ (f \cdot h, g \cdot k) \ (x, y)
\end{aligned}
$$

したがって、任意の入力 $(x,y)$ に対して両辺の値が等しいので、関数の外延性より、

$$
cross(f, g) \cdot cross(h, k) = cross(f \cdot h, g \cdot k)
$$

が成り立つ。 $\blacksquare$
