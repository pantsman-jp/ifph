## 命題

すべての $xss, yss$ について、

$$
concat\ (xss \mathbin{+\!\!+} yss) = concat\ (xss) \mathbin{+\!\!+} concat\ (yss)
$$

が成り立つ。

以下では、$concat$ の再帰定義を

```haskell
concat [] = []
concat (xs : xss) = xs ++ concat xss
```

とする。

また、 $\mathbin{+\!\!+}$ の結合法則は認める。すなわち、すべての $xs, ys, zs$ について、

$$
(xs \mathbin{+\!\!+} ys) \mathbin{+\!\!+} zs = xs \mathbin{+\!\!+} (ys \mathbin{+\!\!+} zs)
$$

が成り立つとする。

## 本題の証明

$xss$ に関する構造的帰納法で示す。

### 1. 基底

$xss = [\ ]$ のとき、

$$
\begin{aligned}
concat\ ([\ ] \mathbin{+\!\!+} yss)
&= concat\ (yss) \\
&= [\ ] \mathbin{+\!\!+} concat\ (yss) \\
&= concat\ ([\ ]) \mathbin{+\!\!+} concat\ (yss)
\end{aligned}
$$

したがって、命題は成り立つ。

### 2. 帰納法の仮定

ある $xss$ について、

$$
concat\ (xss \mathbin{+\!\!+} yss) = concat\ (xss) \mathbin{+\!\!+} concat\ (yss)
$$

が成り立つと仮定する。

### 3. 帰納法のステップ

$xss' = xs : xss$ とすると、

$$
\begin{aligned}
&concat\ ((xs : xss) \mathbin{+\!\!+} yss) \\
&= concat\ (xs : (xss \mathbin{+\!\!+} yss)) \\
&= xs \mathbin{+\!\!+} concat\ (xss \mathbin{+\!\!+} yss) \\
&= xs \mathbin{+\!\!+} (concat\ (xss) \mathbin{+\!\!+} concat\ (yss))
\end{aligned}
$$

ここで、最後の等式には帰納法の仮定を用いた。

一方、 $\mathbin{+\!\!+}$ の結合性より、

$$
\begin{aligned}
&concat\ ((xs : xss)) \mathbin{+\!\!+} concat\ (yss) \\
&= (xs \mathbin{+\!\!+} concat\ (xss)) \mathbin{+\!\!+} concat\ (yss) \\
&= xs \mathbin{+\!\!+} (concat\ (xss) \mathbin{+\!\!+} concat\ (yss))
\end{aligned}
$$

したがって、両辺は等しい。

---

以上より、数学的帰納法によって、

$$
concat\ (xss \mathbin{+\!\!+} yss) = concat\ (xss) \mathbin{+\!\!+} concat\ (yss)
$$

が成り立つ。 $\square$
