## 命題

すべての $xss, yss$ について、

$$
concat\ (xss ++ yss) = concat\ (xss) ++ concat\ (yss)
$$

が成り立つ。

以下では、$concat$ の再帰定義を

```haskell
concat [] = []
concat (xs : xss) = xs ++ concat xss
```

とする。

また、 $++$ の結合法則は認める。すなわち、すべての $xs, ys, zs$ について、

$$
(xs ++ ys) ++ zs = xs ++ (ys ++ zs)
$$

が成り立つとする。

## 本題の証明

$xss$ に関する構造的帰納法で示す。

### 1. 基底

$xss = [\ ]$ のとき、

$$
\begin{aligned}
concat\ ([\ ] ++ yss)
&= concat\ (yss) \\
&= [\ ] ++ concat\ (yss) \\
&= concat\ ([\ ]) ++ concat\ (yss)
\end{aligned}
$$

したがって、命題は成り立つ。

### 2. 帰納法の仮定

ある $xss$ について、

$$
concat\ (xss ++ yss) = concat\ (xss) ++ concat\ (yss)
$$

が成り立つと仮定する。

### 3. 帰納法のステップ

$xss' = xs : xss$ とすると、

$$
\begin{aligned}
&concat\ ((xs : xss) ++ yss) \\
&= concat\ (xs : (xss ++ yss)) \\
&= xs ++ concat\ (xss ++ yss) \\
&= xs ++ (concat\ (xss) ++ concat\ (yss))
\end{aligned}
$$

ここで、最後の等式には帰納法の仮定を用いた。

一方、 $++$ の結合性より、

$$
\begin{aligned}
&concat\ ((xs : xss)) ++ concat\ (yss) \\
&= (xs ++ concat\ (xss)) ++ concat\ (yss) \\
&= xs ++ (concat\ (xss) ++ concat\ (yss))
\end{aligned}
$$

したがって、両辺は等しい。

---

以上より、数学的帰納法によって、

$$
concat\ (xss ++ yss) = concat\ (xss) ++ concat\ (yss)
$$

が成り立つ。 $\square$
