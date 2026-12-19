data Nat = Zero | Succ Nat

sub :: Nat -> Nat -> Nat
m `sub` Zero = m
Zero `sub` Succ n = Zero
Succ m `sub` Succ n = m `sub` n
