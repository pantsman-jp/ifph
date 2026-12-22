## 命題

すべての $xss, yss$ について、

$$
concat\ (xss \text{ ++ } yss) = concat\ (xss) \text{ ++ } concat\ (yss)
$$

が成り立つ。

以下では、$concat$ の再帰定義を

```haskell
concat [] = []
concat (xs : xss) = xs \text{ ++ } concat xss
```

とする。

また、 $\text{ ++ }$ の結合法則は認める。すなわち、すべての $xs, ys, zs$ について、

$$
(xs \text{ ++ } ys) \text{ ++ } zs = xs \text{ ++ } (ys \text{ ++ } zs)
$$

が成り立つとする。

## 本題の証明

$xss$ に関する構造的帰納法で示す。

### 1. 基底

$xss = [\ ]$ のとき、

$$
\begin{aligned}
concat\ ([\ ] \text{ ++ } yss)
&= concat\ (yss) \\
&= [\ ] \text{ ++ } concat\ (yss) \\
&= concat\ ([\ ]) \text{ ++ } concat\ (yss)
\end{aligned}
$$

したがって、命題は成り立つ。

### 2. 帰納法の仮定

ある $xss$ について、

$$
concat\ (xss \text{ ++ } yss) = concat\ (xss) \text{ ++ } concat\ (yss)
$$

が成り立つと仮定する。

### 3. 帰納法のステップ

$xss' = xs : xss$ とすると、

$$
\begin{aligned}
&concat\ ((xs : xss) \text{ ++ } yss) \\
&= concat\ (xs : (xss \text{ ++ } yss)) \\
&= xs \text{ ++ } concat\ (xss \text{ ++ } yss) \\
&= xs \text{ ++ } (concat\ (xss) \text{ ++ } concat\ (yss))
\end{aligned}
$$

ここで、最後の等式には帰納法の仮定を用いた。

一方、 $\text{ ++ }$ の結合性より、

$$
\begin{aligned}
&concat\ ((xs : xss)) \text{ ++ } concat\ (yss) \\
&= (xs \text{ ++ } concat\ (xss)) \text{ ++ } concat\ (yss) \\
&= xs \text{ ++ } (concat\ (xss) \text{ ++ } concat\ (yss))
\end{aligned}
$$

したがって、両辺は等しい。

---

以上より、数学的帰納法によって、

$$
concat\ (xss \text{ ++ } yss) = concat\ (xss) \text{ ++ } concat\ (yss)
$$

が成り立つ。 $\square$
