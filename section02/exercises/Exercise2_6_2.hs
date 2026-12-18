data Jane = MkJane Int

newtype Dick = MkDick Int

f :: Jane -> Int
f (MkJane _) = 1

g :: Dick -> Int
g (MkDick _) = 1

infinity :: Integer
infinity = infinity + 1

-- try these
-- f infinity
-- g infinity
