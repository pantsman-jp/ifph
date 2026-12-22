## 命題

すべての $xs, ys$ について、

$$
length\ (xs \mathbin{+\!\!+} ys) = length\ (xs) + length\ (ys)
$$

が成り立つ。

以下の再帰定義を用いる。

```haskell
length [] = 0
length (x : xs) = 1 + length xs

[] ++ ys = ys
(x : xs) ++ ys = x : (xs ++ ys)
```

## 証明

$xs$ に関する構造的帰納法で示す。

### 1. 基底

$xs = [\ ]$ のとき、

$$
\begin{aligned}
length\ ([\ ] \mathbin{+\!\!+} ys)
&= length\ (ys) \\
&= 0 + length\ (ys) \\
&= length\ ([\ ]) + length\ (ys)
\end{aligned}
$$

したがって、命題は成り立つ。

### 2. 帰納法の仮定

ある $xs$ について、

$$
length\ (xs \mathbin{+\!\!+} ys) = length\ (xs) + length\ (ys)
$$

が成り立つと仮定する。

### 3. 帰納法のステップ

$xs' = x : xs$ とすると、

$$
\begin{aligned}
&length\ ((x : xs) \mathbin{+\!\!+} ys) \\
&= length\ (x : (xs \mathbin{+\!\!+} ys)) \\
&= 1 + length\ (xs \mathbin{+\!\!+} ys) \\
&= 1 + length\ (xs) + length\ (ys)
\quad \text{（帰納法の仮定）} \\
&= length\ (x : xs) + length\ (ys)
\end{aligned}
$$

したがって、命題は成り立つ。

---

以上より、数学的帰納法によって、

$$
length\ (xs \mathbin{+\!\!+} ys) = length\ (xs) + length\ (ys)
$$

が成り立つ。 $\square$
