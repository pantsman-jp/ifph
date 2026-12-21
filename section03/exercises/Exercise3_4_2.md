$x,y$ を整数とし、 $y<0$ とする。

整数除算の定義より、

$$
q=\left \lfloor \frac{x}{y} \right \rfloor
$$

と置くと、剰余は

$$
x \bmod y = x - qy
$$

で与えられる。

床関数の定義から、

$$
q\leq\frac{x}{y}<q+1
$$

が成立する。

ここで $y<0$ なので、不等号の向きが逆転する。

$$
qy\geq x>(q+1)y
$$

両辺から $qy$ を引くと、

$$
0\geq x-qy>y
$$

したがって、題意が示された。 $\square$
