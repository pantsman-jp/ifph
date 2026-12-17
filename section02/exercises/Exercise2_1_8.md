$Bool$ の値域は $\{\mathrm{False},\mathrm{True}\}$ であるので、
場合分けによって3つの性質を証明できる。

## 反射律

任意の $x \in \mathrm{Bool}$ について、

$$
x = \mathrm{False} \quad \lor \quad x = \mathrm{True}
$$

である。

- $x=\mathrm{False}$ のとき、 $\mathrm{False} == \mathrm{False} = \mathrm{True}$。
- $x=\mathrm{True}$ のとき、 $\mathrm{True} == \mathrm{True} = \mathrm{True}$。
-

したがって、

$$
\forall x,\ x == x
$$

が成立する。 $\blacksquare$

## 対称律

$x == y$ が成立すると仮定する。

$Bool$ の等値比較では、両者が同じ値である場合に限り $True$ となる。

したがって、次のいずれかである。

- $x=\mathrm{False}, y=\mathrm{False}$
- $x=\mathrm{True}, y=\mathrm{True}$

いずれの場合も $y == x$ が成立する。

よって、

$$
x == y \implies y == x
$$

が成立する。 $\blacksquare$

## 推移律

$x == y$ かつ $y == z$ が成立すると仮定する。

$y$ の値によって場合分けする。

### $y=\mathrm{False}$ の場合

$x == y$ より $x=\mathrm{False}$、また $y == z$ より $z=\mathrm{False}$ である。

よって $x == z$ が成立する。

### $y=\mathrm{True}$ の場合

$x == y$ より $x=\mathrm{True}$、また $y == z$ より $z=\mathrm{True}$ である。

よって $x == z$ が成立する。

したがって、

$$
(x == y) \land (y == z) \implies x == z
$$

が成立する。 $\blacksquare$
