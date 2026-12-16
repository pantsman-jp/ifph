## 適用可能な簡約規則

対象の式は

$$
add(succ(pred(zero)), zero)
$$

である。

この式には、最初に次の2か所で簡約規則を適用できる。

- 内側の $succ(pred(zero))$
- 外側の $add(succ(\cdots), zero)$

## 2. 2通りの簡約系列

いずれの簡約方法でも簡約結果は $zero$ となる。

### 方法1：内側の式を先に簡約する

$$
\begin{aligned}
add(succ(pred(zero)), zero)
&= add(zero, zero) \\
&= zero
\end{aligned}
$$

### 方法2：外側の式を先に簡約する

$$
\begin{aligned}
add(succ(pred(zero)), zero)
&= succ(add(pred(zero), zero)) \\
&= succ(pred(add(zero,zero))) \\
&= add(zero, zero) \\
&= zero
\end{aligned}
$$
