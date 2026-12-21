融合法則は次のとおり。

$$
f \cdot foldn \ g \ a = foldn \ h \  b
$$

ただし、

$$
f\text{ は正格},\quad
f(a)=b,\quad
f \cdot g=h \cdot f
$$

を満たすものとする。

ここで、有限自然数 $n$ を固定し、関数 $f$ を次のように定義する。

$$
f(x)=x+n
$$

また、次のように設定する。

$$
\begin{aligned}
g&=Succ\\
a&=Zero\\
h&=Succ\\
b&=n
\end{aligned}
$$

各条件を確認する。

### 条件1： $f$ は正格

有限自然数の範囲で融合法則を適用する。

### 条件2： $f(a)=b$

$$
\begin{aligned}
f(Zero)
&=Zero+n\\
&=n
\end{aligned}
$$

ここでは既に示した、

$$
\operatorname{foldn}\ Succ\ Zero\ n=n
$$

を使用している。

### 条件3： $f \cdot g = h \cdot f$

$$
\begin{aligned}
f(Succ\ x)
&=Succ\ x+n\\
&=Succ(x+n)\\
&=Succ(f(x))
\end{aligned}
$$

以上から、融合法則を適用できる。

$$
f \cdot foldn \ Succ \ Zero = foldn \ Succ \ n
$$

---

両辺に有限自然数 $m$ を適用する。

$$
\begin{aligned}
m+n
&=f(m)\\
&=f(\operatorname{foldn}\ Succ\ Zero\ m)\\
&=\operatorname{foldn}\ Succ\ n\ m\\
&=n+m
\end{aligned}
$$

したがって、

$$
m+n=n+m
$$

が任意の有限自然数 $m,n$ について成立する。
