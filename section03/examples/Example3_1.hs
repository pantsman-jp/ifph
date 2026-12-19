data Nat = Zero | Succ Nat

add :: Nat -> Nat -> Nat
m `add` Zero = m
m `add` Succ n = Succ (m `add` n)

mult :: Nat -> Nat -> Nat
m `mult` Zero = Zero
m `mult` Succ n = (m `mult` n) `add` m

pow :: Nat -> Nat -> Nat
m `pow` Zero = Succ Zero
m `pow` Succ n = (m `pow` n) `mult` m

instance Eq Nat where
  Zero == Zero = True
  Zero == Succ n = False
  Succ m == Zero = False
  Succ m == Succ n = m == n

instance Ord Nat where
  Zero < Zero = False
  Zero < Succ n = True
  Succ m < Zero = False
  Succ m < Succ n = m < n

showNat :: Nat -> String
showNat Zero = "Zero"
showNat (Succ Zero) = "Succ Zero"
showNat (Succ (Succ n)) = "Succ (" ++ showNat (Succ n) ++ ")"

sub :: Nat -> Nat -> Nat
m `sub` Zero = m
Succ m `sub` Succ n = m `sub` n

fact :: Nat -> Nat
fact Zero = Succ Zero
fact (Succ n) = Succ n `mult` fact n

fib :: Nat -> Nat
fib Zero = Zero
fib (Succ Zero) = Succ Zero
fib (Succ (Succ n)) = fib (Succ n) `add` fib n

infinity :: Nat
infinity = Succ infinity
