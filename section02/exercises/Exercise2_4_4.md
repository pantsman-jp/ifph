次のインスタンス宣言は可能。

```Haskell
instance (Enum a, Enum b) => Enum (a, b) where
  ...
```

ただし、 $toEnum$ や $fromEnum$ の具体的な定義はプログラマが与える必要がある。
