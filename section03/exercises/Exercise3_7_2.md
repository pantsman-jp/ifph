## 型

次の型シグネチャになる。

```Haskell
arrow2 :: Cnum (a -> a) -> Cnum a -> Cnum a
arrow2 m n = m n
```

$Cnum$ の定義を展開すると、

$$
\begin{aligned}
m &: ((a\to a)\to(a\to a))\to((a\to a)\to(a\to a))\\
n &: (a\to a)\to(a\to a)
\end{aligned}
$$

となる。

ここで重要なのは、

$$
Cnum(a \to a) = Cnum(a) \to Cnum(a)
$$

という関係である。

つまり、 $m$ は $Cnum \ a$ を引数に取り、 $Cnum a$ を返す関数である。
そのため $m \ n$ が成立する。

## なぜ $n^m$ になるか

Church 数の定義から、数値 $n$ を表す Church 数を $n$ とすると、

$$
nf=f^n
$$

が成立します。ここで $f^n$ は、関数 $f$ を $n$ 回合成したものである。

同様に、数値 $m$ を表す Church 数 $m$ は、関数を $m$ 回適用する。

したがって、

$$
(mn)f=\underbrace{n(n(\cdots(n}_{m\text{回}}f)\cdots))
$$

となる。

実際に展開すると、

$$
\begin{aligned}
(mn)f
&=n^m(f)\\
&=f^{n^m}
\end{aligned}
$$

である。

なぜならば、

$$
\begin{aligned}
nf &= f^n\\
n(nf)&=(f^n)^n=f^{n^2}\\
n(n(nf))&=(f^{n^2})^n=f^{n^3}\\
&\vdots\\
n^m(f)&=f^{n^m}
\end{aligned}
$$

となるからである。

これは数値 $n^m$ を表す Church 数の定義そのものである。
