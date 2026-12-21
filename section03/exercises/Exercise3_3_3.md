ここでは、 $Nat$ のうち有限自然数を対象とする。
また、除数は正の自然数に限定する。

## 1. プログラムの構成

まず、比較と減算を定義する。

$less \ m  \ n$ は $m < n$ を判定し、 $minus \  m \ n$ は $m-n$ を計算する。
ただし、 $m<n$ の場合は $Zero$ を返すものとする。

```Haskell
less :: Nat -> Nat -> Bool
less Zero Zero = False
less Zero (Succ _) = True
less (Succ _) Zero = False
less (Succ m) (Succ n) = less m n

minus :: Nat -> Nat -> Nat
m `minus` Zero = m
Zero `minus` Succ _ = Zero
Succ m `minus` Succ n = m `minus` n
```

これらを使って除算を定義する。

```Haskell
quotNat :: Nat -> Nat -> Nat
quotNat _ Zero = error "division by zero"
quotNat m n@(Succ _)
  | m `less` n = Zero
  | otherwise = Succ (quotNat (m `minus` n) n)
```

$quotNat \ m \ n$ は $m/n$ を表す。

この処理を繰り返すことで商を求める。

有限自然数については、除算のたびに被除数が小さくなるため、必ず停止する。

## 2. 仕様を満たすことの証明

示すべき仕様は、

$$
(n\times m)/n=m
$$

である。

ここで $n,m$ は有限自然数であり、 $n>0$ とする。

証明には、まず次の補助命題を使う。

### 補助命題

任意の有限自然数 $x$ と正の有限自然数 $n$ に対して、

$$
quotNat \ (x+n,n) = Succ \ (quotNat\ (x,n))
$$

が成立する。

これは、次の2つの性質から導かれる。

$$
(x+n)\ minus\ n=x
$$

および、

$$
(x+n)\ less\ n=False
$$

いずれも、加算・比較・減算の定義から \(n\) に関する帰納法で証明できる。

したがって、除算の定義により、

$$
\begin{aligned}
quotNat(x+n,n)
&=Succ(quotNat((x+n)\ minus\ n,n))\\
&=Succ(quotNat(x,n))
\end{aligned}
$$

となる。

これで補助命題が示された。

### 本証明

今度は $m$ に関する数学的帰納法で証明する。

帰納法の命題を、

$$
P(m):\quad quotNat(n\times m,n)=m
$$

とします。

#### $m=Zero$ の場合

乗算の定義から、

$$
n\times Zero=Zero
$$

である。

また、$n$ は正の自然数なので、

$$
\begin{aligned}
\operatorname{quotNat}(Zero,n)
&=Zero
\end{aligned}
$$

となる。

したがって、

$$
quotNat(n\times Zero,n)=Zero
$$

が成立する。

#### $m=Succ\ k$ の場合

帰納法の仮定として、

$$
quotNat(n\times k,n)=k
$$

を置く。

示すべきことは、

$$
quotNat(n\times Succ\ k,n)=Succ\ k
$$

である。

$$
\begin{aligned}
&quotNat(n\times Succ\ k,n)\\
&=quotNat((n\times k)+n,n)\\
&=Succ(quotNat(n\times k,n))\\
&=Succ\ k
\end{aligned}
$$

---

数学的帰納法により、任意の有限自然数 $m$ と正の有限自然数 $n$ に対して、

$$
\operatorname{quotNat}(n\times m,n)=m
$$

が成立する。

よって、構成した $quotNat$ は指定された除算の仕様を満たす。
