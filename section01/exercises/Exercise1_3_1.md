$multiply(0, infinity) = 0$ である。`else` 側の評価はされないので $infinity$ の評価もされない。

一方 $multiply(infinity, 0)$ は $infinity$ の評価が停止しないので条件式も評価できず、全体が停止しない。
