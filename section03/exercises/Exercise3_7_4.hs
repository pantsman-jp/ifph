type CEither a b = forall c. (a -> c) -> (b -> c) -> c

leftC :: a -> CEither a b
leftC x f _ = f x

rightC :: b -> CEither a b
rightC y _ g = g y
