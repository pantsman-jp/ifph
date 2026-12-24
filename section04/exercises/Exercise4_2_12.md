$xs$ に関する構造帰納法で示す。
任意のリスト $ys$ と自然数 $k$ について成立することを示す。

証明したい命題を

$$
P(xs): \quad (xs \text{ ++ } ys) !! k =
\begin{cases}
xs !! k & (k < n)\\
ys !! (k-n) & (k \geq n)
\end{cases}
$$

とする。ただし、$n=length\ xs$ である。

### $xs=[\ ]$ の場合

$length\ [\ ]=0$ より、任意の自然数 $k$ に対して $k<0$ は成立しない。

したがって、

$$
\begin{aligned}
([\ ] \text{ ++ } ys)!!k
&=ys!!k\\
&=ys!!(k-0)
\end{aligned}
$$

となり、成立する。

### $xs=x:xs'$ の場合

$xs'$ について命題が成立すると仮定する。

$$
n'=length\ xs'
$$

とおくと、

$$
n=length\ (x:xs')=n'+1
$$

である。

まず、 $k=0$ のとき、

$$
\begin{aligned}
((x:xs') \text{ ++ } ys)!!0
&=(x:(xs' \text{ ++ } ys))!!0\\
&=x\\
&=(x:xs')!!0
\end{aligned}
$$

となる。ここで $0<n$ なので成立する。

次に、 $k=j+1$ とする。

$$
\begin{aligned}
((x:xs') \text{ ++ } ys)!!(j+1)
&=(xs' \text{ ++ } ys)!!j
\end{aligned}
$$

帰納法の仮定より、

$$
=
\begin{cases}
xs'!!j & (j<n')\\
ys!!(j-n') & (j\geq n')
\end{cases}
$$

となる。

一方、

$$
\begin{aligned}
(x:xs')!!(j+1)&=xs'!!j\\
(j+1)<(n'+1)&\iff j<n'\\
(j+1)-(n'+1)&=j-n'
\end{aligned}
$$

である。

したがって、

$$
\begin{aligned}
((x:xs') \text{ ++ } ys)!!(j+1) =
\begin{cases}
(x:xs')!!(j+1) & (j+1<n'+1)\\
ys!!((j+1)-(n'+1)) & (j+1\geq n'+1)
\end{cases}
\end{aligned}
$$

となり、成立する。

以上より、帰納法によって、全ての有限リスト $xs$ および自然数 $k$ について、題意が示された。 $\square$
