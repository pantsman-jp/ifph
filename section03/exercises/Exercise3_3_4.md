## 1. プログラムの構成

前問で構成した自然数の除算関数を $divNat$ と呼ぶことにする。

次のように定義する。

- $0$ の対数は $0$ とする（仕様では制約されていないため）。
- $1$ の対数は $0$ とする。
- $2$ 以上の数については、2で割ってから対数を求め、結果に $Succ$ を適用する。

ここで、 $two$ は $2=Succ(Succ\ Zero)$ を表す。

```Haskell
two :: Nat
two = Succ (Succ Zero)

logNat :: Nat -> Nat
logNat Zero = Zero
logNat (Succ Zero) = Zero
logNat n@(Succ (Succ _)) = Succ (logNat (n `divNat` two))
```

## 2. 仕様を満たすことの証明

証明したい仕様は、

$$
logNat(2 \uparrow m) = m
$$

である。

ここでは $m$ を有限自然数とする。

証明は $m$ に関する数学的帰納法で行う。

### $m=Zero$ の場合

べき乗の定義から、

$$
2\uparrow Zero=Succ\ Zero
$$

である。

したがって、

$$
\begin{aligned}
logNat(2\uparrow Zero)
&=logNat(Succ\ Zero)\\
&=Zero
\end{aligned}
$$

となり、成立。

### $m=Succ\ k$ の場合

帰納法の仮定として、

$$
logNat(2\uparrow k)=k
$$

を置く。

示すべきことは、

$$
logNat(2\uparrow Succ\ k)=Succ\ k
$$

である。

$foldn$ によるべき乗の定義から、

$$
2\uparrow Succ\ k = 2\times(2\uparrow k)
$$

となる。

したがって、

$$
\begin{aligned}
&logNat(2\uparrow Succ\ k)\\
&=logNat(2\times(2\uparrow k))\\
&=Succ\left(
logNat\left(
\frac{2\times(2\uparrow k)}{2}
\right)
\right)\\
&=Succ(logNat(2\uparrow k))\\
&=Succ\ k
\end{aligned}
$$

---

以上より、任意の有限自然数 $m$ に対して、

$$
logNat(2\uparrow m)=m
$$

が成立する。 $\square$
