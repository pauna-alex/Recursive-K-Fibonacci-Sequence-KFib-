Recursive K-Fibonacci Sequence (KFib)

## 🎯 Objective
Implement the function `int kfib(int n, int k)` in x86 assembly to calculate the $n$-th term of a generalized Fibonacci sequence of order $K$. Unlike the standard Fibonacci sequence which sums the previous 2 terms, the **KFib** sequence sums the previous $K$ terms.

## ⚙️ Mathematical Definition
The sequence is defined by the following recurrence relation:

$$
KFib(n, k) = 
\begin{cases} 
0 & \text{if } n < k \\
1 & \text{if } n = k \\
\sum_{i=1}^{k} KFib(n-i, k) & \text{if } n > k 
\end{cases}
$$

**Example for $K=3$ (3-Fib):**
The sequence begins: `0, 0, 1, 1, 2, 4, 7, 13, ...`
* Indices $1, 2 < 3$ $\rightarrow$ value is $0$.
* Index $3 = 3$ $\rightarrow$ value is $1$.
* Index $4$ $\rightarrow$ sum of previous 3 terms $(0+0+1) = 1$.
* Index $5$ $\rightarrow$ sum of previous 3 terms $(0+1+1) = 2$.

## 🚀 Implementation Logic
The implementation must be **strictly recursive**. The function receives the target index $n$ and the order $K$.
1.  **Base Cases:** Check if $n < k$ (return 0) or if $n == k$ (return 1).
2.  **Recursive Step:** If $n > k$, the function must make $K$ recursive calls to compute $KFib(n-1, k) + KFib(n-2, k) + ... + KFib(n-k, k)$.
3.  **Stack Management:** Since the depth of recursion can be significant, proper stack frame management (`enter`, `leave`) and register preservation are crucial to avoid stack corruption.

**Constraints:**
* $2 \le K \le 30$
* $2 \le n \le 40$
* The result is guaranteed to fit within a 32-bit signed integer.
