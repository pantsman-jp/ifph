関数の定義式を1回適用することを1ステップとし、戻り値を完全に評価するものとする。
また、 $m, n$ は自然数の値を表すものとする。

## 1. 第1引数について再帰する定義について

$$
\begin{aligned}
&add \ Zero \ n &= n \\
&add \ (Succ \ m) \ n &= Succ \ (add \ m \ n) \\
\\
&mult \ Zero \ n &= Zero \\
&mult \ (Succ \ m) \ n &= add \ n \ (mult \ m \ n)
\end{aligned}
$$

$mult$ は第1引数について再帰するため、適用回数は $m + 1$ 回である。

また、再帰的な適用1回につき $add \ n$ が呼び出される。
$add$ も第1引数について再帰するため、1回の適用に必要なステップ数は $n + 1$ 回ある。

したがって、合計ステップ数 $T_1(m, n)$ は

$$
\begin{aligned}
T_1(m, n)
&= (m + 1) + m(n + 1) \\
&= mn + 2m + 1
\end{aligned}
$$

## 2. 第2引数について再帰する定義について

$$
\begin{aligned}
&add \ m \ Zero &= m \\
&add \ m \ (Succ \ n) &= Succ \ (add \ m \ n) \\
\\
&mult \ m \ Zero &= Zero \\
&mult \ m \ (Succ \ n) = add \ (mult \ m \ n) \ m
\end{aligned}
$$

$mult$ は第2引数について再帰するため、適用回数は $n + 1$ 回である。

また、再帰的な適用1回につき $add \ m$ が呼び出される。
$add$ は第2引数について再帰するため、1回の適用に必要なステップ数は $m + 1$ 回である。

したがって、合計ステップ数 $T_2(m, n)$ は

$$
\begin{aligned}
T_2(m, n)
&= (n + 1) + n(m + 1) \\
&= mn + 2n + 1
\end{aligned}
$$
