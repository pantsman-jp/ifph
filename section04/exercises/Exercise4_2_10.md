以下のように簡約される。

$$
\begin{aligned}
[head\ xs] \text{ ++ } tail\ xs
&= [head\ [\ ]] \text{ ++ } tail\ [\ ] \\
&= [\bot] \text{ ++ } \bot \\
&= (\bot : [\ ]) \text{ ++ } \bot \\
&= \bot : ([\ ] \text{ ++ } \bot) \\
&= \bot : \bot
\end{aligned}
$$
