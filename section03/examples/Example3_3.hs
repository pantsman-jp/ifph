data Nat = Zero | Succ Nat

foldn :: (a -> a) -> a -> Nat -> a
foldn h c Zero = c
foldn h c (Succ n) = h (foldn h c n)

add, mult, pow :: Nat -> Nat -> Nat
m `add` n = foldn Succ m n
m `mult` n = foldn (add m) Zero n
m `pow` n = foldn (mult m) (Succ Zero) n

fact :: Nat -> Nat
fact = snd . foldn f (Zero, Succ Zero)
  where
    f (m, n) = (Succ m, Succ m `mult` n)

fib :: Nat -> Nat
fib = fst . foldn g (Zero, Succ Zero)
  where
    g (m, n) = (n, m + n)
