data CatList a = Nil | Wrap a | Cat (CatList a) (CatList a)

toList :: CatList a -> [a]
toList xs = toListAux xs []

toListAux :: CatList a -> [a] -> [a]
toListAux Nil ys = ys
toListAux (Wrap x) ys = x : ys
toListAux (Cat xs ys) zs = toListAux xs (toListAux ys zs)

instance (Eq a) => Eq (CatList a) where
  xs == ys = toList xs == toList ys

instance (Ord a) => Ord (CatList a) where
  compare xs ys = compare (toList xs) (toList ys)
