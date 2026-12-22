以下の Haskell プログラムにおける $floor$ 関数を考える。

```Haskell
until :: (a -> Bool) -> (a -> a) -> a -> a
until p f x = if p x then x else until p f (f x)

double :: Integer -> Integer
double n = 2 * n

pair :: (a -> b, a -> c) -> a -> (b, c)
pair (f, g) x = (f x, g x)

cross :: (a -> b, c -> d) -> (a, c) -> (b, d)
cross (f, g) = pair (f . fst, g . snd)

floor :: Float -> Integer
floor x = searchFrom (-1, 1)
  where
    searchFrom = fst . middle . cross (lower, upper)
    lower = until ((<= x) . fromIntegral) double
    upper = until ((> x) . fromIntegral) double
    middle = until done improve
    done (m, n) = (m + 1 == n)
    improve (m, n) = if fromIntegral p <= x then (p, n) else (m, p) where p = (m + n) `div` 2
```

$double$ または $improve$ を1回適用することを $1$ ステップと数えることにする。

## 探索範囲の決定

まず、次の部分を考える。

```Haskell
lower = until ((<= x) . fromIntegral) double
upper = until ((> x) . fromIntegral) double
```

$lower$ は初期値 $-1$ から始めて、

$$
-1,-2,-4,-8,\ldots
$$

と値を2倍していき、初めて $n\leq x$ となった整数を返す。

一方、upper は初期値 $1$ から始めて、

$$
1,2,4,8,\ldots
$$

と値を2倍していき、初めて $n>x$ となった整数を返す。

ここで、$|x|>1$ とする。

### $x>1$ の場合

$lower$ は初期値 $-1$ の時点で条件を満たす。
$upper$ は $2^k>x$ となるまで値を $2$ 倍する。

したがって、

$$
k=\lfloor\log_2 x\rfloor+1
$$

回の $double$ の適用が必要。

### $x<-1$ の場合

$upper$ は初期値 $1$ の時点で条件を満たす。
$lower$ は $-2^k\leq x$ となるまで値を $2$ 倍する。

したがって、

$$
k=\lceil\log_2 |x|\rceil
$$

回の $double$ の適用が必要。

いずれの場合も、

$$
k=\log_2|x|+O(1)
$$

となる。

また、探索終了時には、次の区間が得られる。

$$
\begin{cases}
[-1,2^k] & (x>1)\\
[-2^k,1] & (x<-1)
\end{cases}
$$

どちらの場合も区間の幅は

$$
D=2^k+1
$$

である。

## 二分探索

次に、以下の部分を考える。

```Haskell
middle = until done improve
```

$improve$ は、区間 $[m,n]$ の中点を

$$
p=\left\lfloor\frac{m+n}{2}\right\rfloor
$$

として求め、次のように区間を更新する。

$$
(m,n)\longrightarrow
\begin{cases}
(p,n) & (p\leq x)\\
(m,p) & (p>x)
\end{cases}
$$

このとき、新しい区間の幅は、元の区間の幅の半分になる。

したがって、区間の幅 $D$ は、1ステップごとに最大で

$$
\left\lceil\frac{D}{2}\right\rceil
$$

となる。

最初の区間の幅は $2^k+1$ なので、二分探索のステップ数を $B$ とすると、

$$
k\leq B\leq k+1
$$

である。

実際、$k-1$ 回の更新では区間の幅は少なくとも

$$
\left\lfloor\frac{2^k+1}{2^{k-1}}\right\rfloor=2
$$

であり、終了条件 $m+1=n$ を満たさない。
一方、$k+1$ 回更新すれば区間の幅は必ず $1$ 以下になる。

したがって、

$$
B=k+O(1)
$$

である。

## 合計ステップ数

探索範囲の決定に必要なステップ数は $k$、二分探索に必要なステップ数は $k+O(1)$ である。

よって、合計ステップ数 $T$ は、

$$
\begin{aligned}
T
&=k+(k+O(1))\\
&=2k+O(1)\\
&=2\log_2|x|+O(1)
\end{aligned}
$$

となる。

したがって、このプログラムは、 $|x|>1$ に対して、おおよそ

$$
2\log_2|x|
$$

ステップで計算を行う。 $\square$
