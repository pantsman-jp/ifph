data Nat = Zero | Succ Nat

add :: Nat -> Nat -> Nat
Zero `add` n = n
Succ m `add` n = Succ (m `add` n)

mult :: Nat -> Nat -> Nat
Zero `mult` n = Zero
Succ m `mult` n = n `add` (m `mult` n)

-- 第1引数だけに対するパターン照合を使うという制約のもとでは、累乗算の定義は不可能。
