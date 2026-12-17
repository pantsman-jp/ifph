$$
\begin{aligned}
&const \ x \ y &= x \\
&subst \ f \ g \ x &= f \ x \ (g \ x) \\
&apply \ f \ x &= f \ x \\
&flip \ f \ x \ y &= f \ y \ x
\end{aligned}
$$

上記の関数に適切な多相型を与えると以下のようになる。

$$
\begin{aligned}
&const &:: a \to b \to a \\
&subst &:: (a \to b \to c) \to (a \to b) \to a \to c \\
&apply &:: (a \to b) \to a \to b \\
&flip &:: (a \to b \to c) \to b \to a \to c
\end{aligned}
$$
