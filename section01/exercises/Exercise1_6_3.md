## $strange$ について

$strange \ f \ g = g \ (f \ g)$ について、各変数に型を割り当てる。

$g$ を関数とすると $g :: \alpha \to \beta$ である。
$f, g$ は $g$ に渡される引数なので $f \ g :: \alpha$ である。

したがって $f :: (\alpha \to \beta) \to \alpha$ となる。
$g \ (f \ g)$ の戻り値は $\beta$ である。

よって、

$$
strange :: ((\alpha \to \beta) \to \alpha) \to (\alpha \to \beta) \to \beta
$$

## $stranger$ について

$stranger \ f = f \ f$ について $f$ に型を割り当てようとする。

$f \ f$ が成立するには、関数としての $f$ の引数の型と、
引数として渡される $f$ 自身の型が一致する必要がある。

仮に $f :: \alpha \to \beta$ とすると、引数として渡される $f$ の型は $\alpha$ であることが要請される。

しかし、 $f$ 自身の型は $\alpha \to \beta$ なので、 $\alpha = \alpha \to \beta$という条件が必要になる。

これは有限の型では成立しない。
型変数 $\alpha$ が、自分自身を含む型である関数型と一致しなければならないためである。

したがって、 $stranger$ に通常の多相型は割り当てられない。
