$$
foldn \ Succ \ Zero \ n = n
$$

を示す。

有限数、疑数、無限数の3つに分けて証明する。。

まず、記述を簡潔にするため、

$$
F(n) = foldn \ Succ \ Zero \ n
$$

と置く。

foldn の定義から、次の性質が得られる。

$$
\begin{aligned}
F(Zero) &= Zero \\
F(Succ \ n) &= Succ \ F(n)
\end{aligned}
$$

また、未定義値 $\bot$ に対しては、パターンマッチングができないため、

$$
F(\bot)=\bot
$$

となる。

## 1. 有限数の場合

有限数は、 $Zero$ に $Succ$ を有限回適用した値である。

通常の数学的帰納法で証明する。

### $n = Zero$ の場合

$$
F(Zero)=Zero
$$

定義から直ちに成立する。

### $n=Succ\ k$ の場合

帰納法の仮定として、

$$
F(k)=k
$$

を置く。

$$
\begin{aligned}
F(Succ\ k)
&=Succ(F(k))\\
&=Succ\ k
\end{aligned}
$$

したがって、有限数について成立する。

## 2. 疑数の場合

疑数は $\bot$ に $Succ$ を有限回適用した値である。

疑数についても $Succ$ の適用回数に関する帰納法で証明できる。

### $n=\bot$の場合

$$
F(\bot)=\bot
$$

パターンマッチングができないため、直ちに成立する。

### $n=Succ\ k$

帰納法の仮定として、

$$
F(k)=k
$$

を置く。

$$
\begin{aligned}
F(Succ\ k)
&=Succ(F(k))\\
&=Succ\ k
\end{aligned}
$$

したがって、疑数についても成立する。

## 3. 無限数の場合

無限数を $infinity$ とし、その定義を

$$
infinity=Succ\ infinity
$$

とする。

$foldn$ の定義から、

$$
\begin{aligned}
F(infinity)
&=F(Succ\ infinity)\\
&= Succ\ (F(infinity))
\end{aligned}
$$

となる。

つまり、

$$
F(infinity)=Succ(F(infinity))
$$

である。

ここで、 $Nat$ の値のうち、

$$
x=Succ\ x
$$

を満たすものは無限数 $infinity$ だけである。

有限数は有限回の $Succ$ の後に $Zero$ に到達し、
疑数は有限回の $Succ$ の後に $\bot$ に到達するため、この等式を満たさない。

したがって、

$$
F(infinity)=infinity
$$

が成立する。

以上より、有限数、疑数、無限数のすべてについて、

$$
foldn \ Succ\ Zero\ n=n
$$

が成立する。
