type Coeffs = (Float, Float, Float)

type Roots = (Float, Float)

-- roots :: Coeffs -> Roots
-- roots ...

type Position = (Float, Float)

-- type Angle = Float

type Distance = Float

move :: Distance -> Angle -> Position -> Position
move d a (x, y) = (x + d * cos a, y + d * sin a)

type Pairs a = (a, a)

type Automorph a = a -> a

type Flag a = (a, Bool)

type Bools = Pairs Bool

data OneTwo a = One a | Two (Pairs a)

-- 2.6.1

-- data Angle = MkAngle Float
newtype Angle = MkAngle Float

instance Eq Angle where
  MkAngle x == MkAngle y = normalise x == normalise y

normalise :: Float -> Float
normalise x
  | x < 0 = normalise (x + rot)
  | x >= rot = normalise (x - rot)
  | otherwise = x
  where
    rot = 2 * pi
