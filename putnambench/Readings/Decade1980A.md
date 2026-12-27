# The 1980s, A problems (47 problems)

Declarations: PutnamBench/Decade1980A.lean. IR statements, generated directly from the full Lean types. The checker parses each body below as displayed, renders the parse as a Lean proposition and asks the kernel to compare it with the declaration's entire type. [How it is checked](../README.md) · [Reading index](README.md) · [Check log](RUN-LOG.md)

## `putnam_1980_a2`

Let r and s be natural numbers. Let abcdlcm be a sequence of sequences of relations between natural numbers and natural numbers.

Suppose that r, s > 0. Suppose that for all a, b, c, d ∈ ℕ, abcdlcm(a, b, c, d) if and only if (a, b, c, d > 0 and 3<sup>r</sup> · 7<sup>s</sup> = *lcm*(*lcm*(a, b), c) and 3<sup>r</sup> · 7<sup>s</sup> = *lcm*(*lcm*(a, b), d) and 3<sup>r</sup> · 7<sup>s</sup> = *lcm*(*lcm*(a, c), d) and 3<sup>r</sup> · 7<sup>s</sup> = *lcm*(*lcm*(b, c), d)).

Then the *cardinality* of (the set of tuples (a, b, c, d) in ℕ × ℕ × ℕ × ℕ such that abcdlcm(a, b, c, d)) = *answer to Putnam 1980 A2*(r, s).

[Lean declaration](../PutnamBench/Decade1980A.lean#L26) · `PutnamBench.putnam_1980_a2`

## `putnam_1980_a3`

∫<sub>(0, π / 2)</sub> 1 / (1 + *tan*(x)<sup>√2</sup>) dx = *answer to Putnam 1980 A3*.

[Lean declaration](../PutnamBench/Decade1980A.lean#L44) · `PutnamBench.putnam_1980_a3`

## `putnam_1980_a4`

For all a, b, c ∈ ℤ, let abcvals(a, b, c) be the statement that (it is not the case that (a = 0 and b = 0 and c = 0)) and |a| < 1000000 and |b| < 1000000 and |c| < 1000000.

All of the following hold:
- There are a, b, c ∈ ℤ such that abcvals(a, b, c) and |a + b · √2 + c · √3| < 10<sup>−(11 : ℝ)</sup>.
- Let a, b and c be integers. Suppose that abcvals(a, b, c). Then |a + b · √(2 : ℝ) + c · √(3 : ℝ)| > 10<sup>−(21 : ℝ)</sup>.

[Lean declaration](../PutnamBench/Decade1980A.lean#L57) · `PutnamBench.putnam_1980_a4`

## `putnam_1980_a5`

Let P be a polynomial over ℝ.

Suppose that *degree*(P) > 0.

Then {x ∈ ℝ : 0 = ∫<sub>0</sub><sup>x</sup> P(t) · *sin*(t) dt and 0 = ∫<sub>0</sub><sup>x</sup> P(t) · *cos*(t) dt} is *a finite set*.

[Lean declaration](../PutnamBench/Decade1980A.lean#L74) · `PutnamBench.putnam_1980_a5`

## `putnam_1980_a6`

Let C denote the set of functions f from ℝ to ℝ such that f is continuously differentiable on [0, 1] and f(0) = 0 and f(1) = 1.

Then *answer to Putnam 1980 A6* is the *greatest* element of {r ∈ ℝ : r ≤ ∫<sub>(0, 1)</sub> |*derivative*(f, x) − f(x)| dx for every f ∈ C}.

[Lean declaration](../PutnamBench/Decade1980A.lean#L91) · `PutnamBench.putnam_1980_a6`

## `putnam_1981_a1`

For all n, k ∈ ℕ, let P(n, k) be the statement that 5<sup>k</sup> ∣ ∏<sub>1 ≤ m ≤ n</sub> m<sup>m</sup>. Let E be a sequence of natural numbers.

Suppose that for every n ∈ {j ∈ ℕ : j ≥ 1}, P(n, E(n)) and for every k ∈ ℕ, if P(n, k), then k ≤ E(n).

Then E(n) / n<sup>2</sup> → *answer to Putnam 1981 A1* as n → ∞.

[Lean declaration](../PutnamBench/Decade1980A.lean#L109) · `PutnamBench.putnam_1981_a1`

## `putnam_1981_a3`

Let f be the function from ℝ to ℝ defined by f(t) = exp(−t) · ∫<sub>y ∈ [0, t)</sub> ∫<sub>x ∈ [0, t)</sub> (exp(x) − exp(y)) / (x − y) dx dy.

The following holds if and only if *answer to Putnam 1981 A3* is true:
- There is L ∈ ℝ such that f(x) → L as x → ∞.

[Lean declaration](../PutnamBench/Decade1980A.lean#L125) · `PutnamBench.putnam_1981_a3`

## `putnam_1981_a5`

Let Q be the function from ℝ[X] to ℝ[X] defined by Q(P) = (X<sup>2</sup> + 1) · P · (the derivative of P) + X · (P<sup>2</sup> + (the derivative of P)<sup>2</sup>). Let n be the function from ℝ[X] to ℝ defined by n(P) = the *number of elements* of (the set of x ∈ (1, ∞) such that P(x) = 0).

The following holds if and only if *answer to Putnam 1981 A5* is true:
- Let P be a polynomial over ℝ. Then the *number of elements* of {x ∈ ℝ : (the value of Q(P) at x) = 0} ≥ 2 · n(P) − 1.

[Lean declaration](../PutnamBench/Decade1980A.lean#L141) · `PutnamBench.putnam_1981_a5`

## `putnam_1982_a2`

Let B be the sequence of functions from ℝ to ℝ defined by B(n, x) = ∑<sub>1 ≤ k ≤ n</sub> k<sup>x</sup>. Let f be the sequence of real numbers defined by f(n) = B(n, log<sub>n</sub>(2)) / (n · log<sub>2</sub>(n))<sup>2</sup>.

The following holds if and only if *answer to Putnam 1982 A2* is true:
- There is L ∈ ℝ such that ∑<sub>2 ≤ j ≤ N</sub> f(j) → L as N → ∞.

[Lean declaration](../PutnamBench/Decade1980A.lean#L159) · `PutnamBench.putnam_1982_a2`

## `putnam_1982_a3`

∫<sub>0</sub><sup>t</sup> (*arctan*(π · x) − *arctan*(x)) / x dx → *answer to Putnam 1982 A3* as t → ∞.

[Lean declaration](../PutnamBench/Decade1980A.lean#L173) · `PutnamBench.putnam_1982_a3`

## `putnam_1982_a4`

For all functions y and z from ℝ to ℝ, let solution(y, z) be the statement that y(0) = 1 and z(0) = 0 and y is continuously differentiable and z is continuously differentiable and for every x ∈ ℝ, y′(x) = −1 · z(x)<sup>3</sup> and z′(x) = y(x)<sup>3</sup>. Let f and g be functions from ℝ to ℝ.

Suppose that solution(f, g). Suppose that there are no functions f₁ and g₁ from ℝ to ℝ such that (f ≠ f₁ or g ≠ g₁) and solution(f₁, g₁).

Then there is L ∈ ℝ such that L > 0 and f is *periodic* with period L and g is *periodic* with period L.

[Lean declaration](../PutnamBench/Decade1980A.lean#L191) · `PutnamBench.putnam_1982_a4`

## `putnam_1982_a5`

Let a, b, c and d be integers.

Suppose that a, b, c, d > 0. Suppose that a + c ≤ 1982. Suppose that in ℝ, a / b + c / d < 1.

Then in ℝ, 1 − a / b − c / d > 1 / 1983<sup>3</sup>.

[Lean declaration](../PutnamBench/Decade1980A.lean#L212) · `PutnamBench.putnam_1982_a5`

## `putnam_1982_a6`

The following holds if and only if *answer to Putnam 1982 A6* is true:
- Let b be a sequence of natural numbers. Let x be a sequence of real numbers. Suppose that b maps {m ∈ ℕ : m ≥ 1} *bijectively onto* {m ∈ ℕ : m ≥ 1}. Suppose that (n ↦ |x(n)|) is *strictly decreasing on* {m ∈ ℕ : m ≥ 1}. Suppose that (|b(n) − n| : ℝ) · |x(n)| → 0 as n → ∞. Suppose that ∑<sub>1 ≤ k ≤ n</sub> x(k) → 1 as n → ∞. Then ∑<sub>1 ≤ k ≤ n</sub> x(b(k)) → 1 as n → ∞.

[Lean declaration](../PutnamBench/Decade1980A.lean#L233) · `PutnamBench.putnam_1982_a6`

## `putnam_1983_a1`

the *cardinality* of {n ∈ ℤ : n > 0 and (n ∣ 10<sup>40</sup> or n ∣ 20<sup>30</sup>)} = *answer to Putnam 1983 A1*.

[Lean declaration](../PutnamBench/Decade1980A.lean#L249) · `PutnamBench.putnam_1983_a1`

## `putnam_1983_a3`

Let p ∈ ℕ. Let F be a sequence of natural numbers.

Suppose that p is *odd* and *prime*. Suppose that F(n) = ∑<sub>i = 0</sub><sup>(p − 1)₊ − 1</sup> (i + 1) · n<sup>i</sup> for every n ∈ ℕ.

Let a ∈ {1, …, p}. Let b ∈ {1, …, p}.

Suppose that a ≠ b.

Then it is not the case that F(a) ≡ F(b) (mod p).

[Lean declaration](../PutnamBench/Decade1980A.lean#L261) · `PutnamBench.putnam_1983_a3`

## `putnam_1983_a4`

Let k and m be natural numbers. Let S ∈ ℤ.

Suppose that k > 0. Suppose that m = (6 · k − 1)₊. Suppose that S = ∑<sub>1 ≤ j ≤ (2 · k − 1)₊</sub> (−1)<sup>j + 1</sup> · ((m choose (3 · j − 1)₊) : ℤ).

Then S ≠ 0.

[Lean declaration](../PutnamBench/Decade1980A.lean#L279) · `PutnamBench.putnam_1983_a4`

## `putnam_1983_a5`

The following holds if and only if *answer to Putnam 1983 A5* is true:
- There is α ∈ ℝ with the following properties:
  - α > 0.
  - Let n ∈ ℕ with n > 0. Then ⌊α<sup>n</sup>⌋ − n is *even*.

[Lean declaration](../PutnamBench/Decade1980A.lean#L294) · `PutnamBench.putnam_1983_a5`

## `putnam_1983_a6`

Let F be the function from ℝ to ℝ defined by F(a) = (a<sup>4</sup> / exp(a<sup>3</sup>)) · ∫<sub>0</sub><sup>a</sup> ∫<sub>0</sub><sup>a − x</sup> exp(x<sup>3</sup> + y<sup>3</sup>) dy dx.

Then F(x) → *answer to Putnam 1983 A6* as x → ∞.

[Lean declaration](../PutnamBench/Decade1980A.lean#L306) · `PutnamBench.putnam_1983_a6`

## `putnam_1984_a2`

∑<sub>k ≥ 1</sub> 6<sup>(k : ℕ)</sup> / ((3<sup>(k : ℕ) + 1</sup> − 2<sup>(k : ℕ) + 1</sup>) · (3<sup>(k : ℕ)</sup> − 2<sup>(k : ℕ)</sup>)) = *answer to Putnam 1984 A2*.

[Lean declaration](../PutnamBench/Decade1980A.lean#L317) · `PutnamBench.putnam_1984_a2`

## `putnam_1984_a3`

Let n ∈ ℕ. Let a and b be real numbers. Let Mₙ be a function from ℝ to matrices of size (2 · n) × (2 · n) over ℝ. Let polyabn be a function from {0, 1, 2} to ℝ.

Suppose that n > 0. Suppose that a ≠ b. Suppose that Mₙ is given by Mₙ(x, i, j) = (x if i = j, and otherwise (a if (i + j : ℕ) is *even*, and b otherwise)) for x ∈ ℝ and i, j ∈ {0, …, 2 · n − 1}. Suppose that polyabn(0) = a and polyabn(1) = b and polyabn(2) = n.

Then (the *determinant* of Mₙ(x)) / (x − a)<sup>(2 · n − 2)₊</sup> → *polynomial in three variables answering Putnam 1984 A3*(polyabn) as x → a with x ≠ a.

[Lean declaration](../PutnamBench/Decade1980A.lean#L335) · `PutnamBench.putnam_1984_a3`

## `putnam_1984_a5`

Let R be a set of functions from {0, 1, 2} to ℝ. Let w be a function from ({0, 1, 2} → ℝ) to ℝ.

Suppose that R = (the set of functions p from {0, 1, 2} to ℝ such that (p(i) ≥ 0 for every element i of {0, 1, 2}) and p(0) + p(1) + p(2) ≤ 1). Suppose that w(p) = 1 − p(0) − p(1) − p(2) for every function p from {0, 1, 2} to ℝ.

Then with (a, b, c, d, n) = *five natural numbers answering Putnam 1984 A5*, a, b, c, d, n > 0 and ∫<sub>p ∈ R</sub> p(0)<sup>1</sup> · p(1)<sup>9</sup> · p(2)<sup>8</sup> · w(p)<sup>4</sup> dp = a! · b! · c! · d! / n!.

[Lean declaration](../PutnamBench/Decade1980A.lean#L359) · `PutnamBench.putnam_1984_a5`

## `putnam_1984_a6`

Let f be a sequence of natural numbers.

Suppose that *some*(f(n)) = *first element satisfying*((d ↦ (*true* if d ≠ 0, and *false* otherwise)), the digits of (n!) in base 10 from right to left) for every n ∈ ℕ.

For every x ∈ ℕ, every sequence φ of natural numbers and every p ∈ ℕ, let IsPeriodicFrom(x, φ, p) be the statement that φ ∘ (t ↦ t + x) is *periodic* with period p. For every x ∈ ℕ, every sequence g of natural numbers and every p ∈ ℕ, let P(x, g, p) be the statement that *if-then-else*(*equal to*(p, 0), the type ((q : ℕ) → (a proof that if q > 0, then IsPeriodicFrom(x, g, q) does not hold)), *least*({q ∈ ℕ : 0 < q and IsPeriodicFrom(x, g, q)}, p)).

There is a sequence g of natural numbers with the following properties:
- Let k ∈ ℕ with k > 0. Let a be a function from {0, …, k − 1} to ℕ. Suppose that a is injective. Then f(∑<sub>0 ≤ i < k</sub> 5<sup>a(i)</sup>) = g(∑<sub>0 ≤ i < k</sub> a(i)).
- P(1, g, *answer to Putnam 1984 A6*).

[Lean declaration](../PutnamBench/Decade1980A.lean#L384) · `PutnamBench.putnam_1984_a6`

## `putnam_1985_a1`

With (a, b, c, d) = *four natural numbers answering Putnam 1985 A1*, the *number of elements* of (the set of tuples (A₁, A₂, A₃) in (sets of integers) × (sets of integers) × (sets of integers) such that (A₁ ∪ A₂) ∪ A₃ = {1, 2, …, 10} and (A₁ ∩ A₂) ∩ A₃ = ∅) = 2<sup>a</sup> · 3<sup>b</sup> · 5<sup>c</sup> · 7<sup>d</sup>.

[Lean declaration](../PutnamBench/Decade1980A.lean#L404) · `PutnamBench.putnam_1985_a1`

## `putnam_1985_a3`

Let d ∈ ℝ. Let a be a sequence of sequences of real numbers.

Suppose that a(m, 0) = d / 2<sup>m</sup> for every m ∈ ℕ. Suppose that for all m, j ∈ ℕ, a(m, j + 1) = a(m, j)<sup>2</sup> + 2 · a(m, j).

Then a(n, n) → *answer to Putnam 1985 A3*(d) as n → ∞.

[Lean declaration](../PutnamBench/Decade1980A.lean#L419) · `PutnamBench.putnam_1985_a3`

## `putnam_1985_a4`

Let a be a sequence of natural numbers.

Suppose that a(1) = 3. Suppose that for every i ≥ 1, a(i + 1) = 3<sup>a(i)</sup>.

Then *answer to Putnam 1985 A4* equals {k ∈ {0, …, 99} : for every N ∈ ℕ, there is i ≥ N such that a(i) mod 100 = k}.

[Lean declaration](../PutnamBench/Decade1980A.lean#L436) · `PutnamBench.putnam_1985_a4`

## `putnam_1985_a5`

Let I be the sequence of real numbers defined by I(m) = ∫<sub>0</sub><sup>2 · π</sup> ∏<sub>1 ≤ k ≤ m</sub> *cos*(k · x) dx.

Then {m ∈ {1, …, 10} : I(m) ≠ 0} = *answer to Putnam 1985 A5*.

[Lean declaration](../PutnamBench/Decade1980A.lean#L451) · `PutnamBench.putnam_1985_a5`

## `putnam_1985_a6`

Let Γ be a function from ℝ[X] to ℝ. Let f be a polynomial over ℝ.

Suppose that Γ is given by Γ(p) = ∑<sub>k = 0</sub><sup>(the *natural degree* of p)</sup> (the coefficient of degree k in p)<sup>2</sup> for a polynomial p over ℝ. Suppose that f = 3 · X<sup>2</sup> + 7 · X + 2.

Let g = *polynomial answer to Putnam 1985 A6*.

All of the following hold:
- g(0) = 1.
- Let n ∈ ℕ with n ≥ 1. Then Γ(f<sup>n</sup>) = Γ(g<sup>n</sup>).

[Lean declaration](../PutnamBench/Decade1980A.lean#L468) · `PutnamBench.putnam_1985_a6`

## `putnam_1986_a1`

Let S be a set of real numbers. Let f be a function from ℝ to ℝ.

Suppose that S = {x ∈ ℝ : x<sup>4</sup> + 36 ≤ 13 · x<sup>2</sup>}. Suppose that f is given by f(x) = x<sup>3</sup> − 3 · x for x ∈ ℝ.

Then *answer to Putnam 1986 A1* is the greatest r ∈ ℝ for which there is x ∈ S such that f(x) = r.

[Lean declaration](../PutnamBench/Decade1980A.lean#L487) · `PutnamBench.putnam_1986_a1`

## `putnam_1986_a2`

*floor*((10 : ℝ)<sup>20000</sup> / (10<sup>100</sup> + 3)) mod 10 = *answer to Putnam 1986 A2*.

[Lean declaration](../PutnamBench/Decade1980A.lean#L501) · `PutnamBench.putnam_1986_a2`

## `putnam_1986_a3`

Let cot be the function from ℝ to ℝ defined by cot(θ) = *cos*(θ) / *sin*(θ). Let arccot be a function from ℝ to ℝ.

Suppose that for every t ∈ ℝ with t ≥ 0, arccot(t) ∈ (0, π / 2] and cot(arccot(t)) = t.

Then ∑<sub>n = 0</sub><sup>∞</sup> arccot(n<sup>2</sup> + n + 1) = *answer to Putnam 1986 A3*.

[Lean declaration](../PutnamBench/Decade1980A.lean#L515) · `PutnamBench.putnam_1986_a3`

## `putnam_1986_a4`

Let f be the sequence of natural numbers defined by f(n) = the *number of elements* of (the set of matrices A of size n × n over ℤ such that (for all i, j ∈ {0, …, n − 1}, A(i, j) ∈ {−1, 0, 1}) and there is S ∈ ℤ such that ∑<sub>0 ≤ i < n</sub> A(i, ϕ(i)) = S for every permutation ϕ of {0, …, n − 1}).

Then with (a1, b1, a2, b2, a3, b3, a4) = *seven rational numbers answering Putnam 1986 A4*, for every n ∈ ℕ with n > 0, f(n) = a1 · b1<sup>n</sup> + a2 · b2<sup>n</sup> + a3 · b3<sup>n</sup> + a4.

[Lean declaration](../PutnamBench/Decade1980A.lean#L535) · `PutnamBench.putnam_1986_a4`

## `putnam_1986_a5`

Let n ≥ 1. Let f be a function from {0, …, n − 1} to (({0, …, n − 1} → ℝ) → ℝ).

Suppose that f(i) is 2 times continuously differentiable for every i ∈ {0, …, n − 1}.

Let C be a function from {0, …, n − 1} and {0, …, n − 1} to ℝ.

Suppose that for all i, j ∈ {0, …, n − 1}, ∂<sub>j</sub>(f(i))(x) − ∂<sub>i</sub>(f(j))(x) = C(i, j) for every function x from {0, …, n − 1} to ℝ.

Then there is a function g from ({0, …, n − 1} → ℝ) to ℝ, depending only on n, f and C, with the following property.

Let i ∈ {0, …, n − 1}.

Then (x ↦ f(i, x) + ∂<sub>i</sub>g(x)) is *linear* over ℝ.

[Lean declaration](../PutnamBench/Decade1980A.lean#L554) · `PutnamBench.putnam_1986_a5`

## `putnam_1986_a6`

Let n ∈ ℕ with n > 0. Let a be a sequence of real numbers. Let b be a sequence of natural numbers.

Suppose that b(i) > 0 for every i ∈ {1, …, n}. Suppose that for all i, j ∈ {1, …, n}, if b(i) = b(j), then i = j.

Let f be a polynomial over ℝ.

Suppose that (1 − x)<sup>n</sup> · f(x) = 1 + (∑<sub>i : i ∈ {1, …, n}</sub> a(i) · x<sup>b(i)</sup>) for every x ∈ ℝ.

Then f(1) = *answer to Putnam 1986 A6*(b, n).

[Lean declaration](../PutnamBench/Decade1980A.lean#L577) · `PutnamBench.putnam_1986_a6`

## `putnam_1987_a1`

Let A, B, C and D be sets of pairs in ℝ × ℝ.

Suppose that A = (the set of pairs (x, y) in ℝ × ℝ such that x<sup>2</sup> + y<sup>2</sup> ≠ 0 and x<sup>2</sup> − y<sup>2</sup> = x / (x<sup>2</sup> + y<sup>2</sup>)). Suppose that B = (the set of pairs (x, y) in ℝ × ℝ such that x<sup>2</sup> + y<sup>2</sup> ≠ 0 and 2 · x · y + y / (x<sup>2</sup> + y<sup>2</sup>) = 3). Suppose that C = (the set of pairs (x, y) in ℝ × ℝ such that x<sup>3</sup> − 3 · x · y<sup>2</sup> + 3 · y = 1). Suppose that D = (the set of pairs (x, y) in ℝ × ℝ such that 3 · x<sup>2</sup> · y − 3 · x − y<sup>3</sup> = 0).

Then A ∩ B = C ∩ D.

[Lean declaration](../PutnamBench/Decade1980A.lean#L598) · `PutnamBench.putnam_1987_a1`

## `putnam_1987_a2`

Let seqind, seqsize and f be sequences of natural numbers.

Suppose that seqind(1) = 1 and for every i ≥ 2, seqind(i) = seqind((i − 1)₊) + (the *length* of (the digits of (i − 1)₊ in base 10 from right to left)). Suppose that for every i ≥ 1, seqsize(seqind(i) + j) = the *length* of (the digits of i in base 10 from right to left) for every j ∈ {0, …, (the *length* of (the digits of i in base 10 from right to left)) − 1}. Suppose that f(n) = seqsize(10<sup>n</sup>) for every n ∈ ℕ.

Then f(1987) = *answer to Putnam 1987 A2*.

[Lean declaration](../PutnamBench/Decade1980A.lean#L616) · `PutnamBench.putnam_1987_a2`

## `putnam_1987_a5`

Let curl be a function from (({0, 1, 2} → ℝ) → {0, 1, 2} → ℝ) and ({0, 1, 2} → ℝ) to ({0, 1, 2} → ℝ).

Suppose that for every function f from ({0, 1, 2} → ℝ) to ({0, 1, 2} → ℝ), curl(f, x) = the vector (∂<sub>1</sub>f(x, 2) − ∂<sub>2</sub>f(x, 1), ∂<sub>2</sub>f(x, 0) − ∂<sub>0</sub>f(x, 2), ∂<sub>0</sub>f(x, 1) − ∂<sub>1</sub>f(x, 0)) for every function x from {0, 1, 2} to ℝ.

Let G be a function from ({0, 1} → ℝ) to ({0, 1, 2} → ℝ).

Suppose that for all x, y ∈ ℝ, G(the vector (x, y)) = the vector (−y / (x<sup>2</sup> + 4 · y<sup>2</sup>), x / (x<sup>2</sup> + 4 · y<sup>2</sup>), 0).

The following holds if and only if *answer to Putnam 1987 A5* is true:
- There is a function F from ({0, 1, 2} → ℝ) to ({0, 1, 2} → ℝ) with the following properties:
  - F is continuously differentiable on (the set of functions v from {0, 1, 2} to ℝ such that v ≠ the vector (0, 0, 0)).
  - Let x be a function from {0, 1, 2} to ℝ. Suppose that x ≠ 0. Then curl(F, x) = 0.
  - For all x, y ∈ ℝ, F(the vector (x, y, 0)) = G(the vector (x, y)).

[Lean declaration](../PutnamBench/Decade1980A.lean#L639) · `PutnamBench.putnam_1987_a5`

## `putnam_1987_a6`

Let a be the sequence of natural numbers defined by a(n) = the *number of elements* of {i ∈ {0, …, (the *length* of (the digits of n in base 3 from right to left)) − 1} : (the digits of n in base 3 from right to left)[i] = 0}.

Then *answer to Putnam 1987 A6* equals {x ∈ ℝ : x > 0 and ∑<sub>n = 0</sub><sup>∞</sup> x<sup>a(n)</sup> / n<sup>3</sup> converges absolutely}.

[Lean declaration](../PutnamBench/Decade1980A.lean#L661) · `PutnamBench.putnam_1987_a6`

## `putnam_1988_a1`

Let R denote the set of functions p from {0, 1} to ℝ such that |p(0)| − |p(1)| ≤ 1 and |p(1)| ≤ 1.

Then *answer to Putnam 1988 A1* equals the area of R.

[Lean declaration](../PutnamBench/Decade1980A.lean#L675) · `PutnamBench.putnam_1988_a1`

## `putnam_1988_a2`

Let f be the function from ℝ to ℝ defined by f(x) = exp(x<sup>2</sup>).

*answer to Putnam 1988 A2* is true if and only if the following holds:
- There are a, b ∈ ℝ with the following properties:
  - a < b.
  - There is a function g from ℝ to ℝ with the following properties:
    - There is x ∈ ℝ with a < x < b such that g(x) ≠ 0.
    - g is differentiable on the open interval (a, b).
    - Let x ∈ ℝ with a < x < b. Then (y ↦ f(y) · g(y))′(x) = f′(x) · g′(x).

[Lean declaration](../PutnamBench/Decade1980A.lean#L695) · `PutnamBench.putnam_1988_a2`

## `putnam_1988_a3`

*answer to Putnam 1988 A3* equals {x ∈ ℝ : there is L ∈ ℝ such that ∑<sub>1 ≤ n ≤ t</sub> ((1 / n) / *sin*(1 / n) − 1)<sup>x</sup> → L as t → ∞ in ℕ}.

[Lean declaration](../PutnamBench/Decade1980A.lean#L713) · `PutnamBench.putnam_1988_a3`

## `putnam_1988_a4`

For every n ∈ ℕ, let p(n) be the statement that for every function color from ℝ<sup>2</sup> to {0, …, n − 1}, there are r, q ∈ ℝ<sup>2</sup> such that color(r) = color(q) and *distance*(r, q) = 1.

Then with (a, b) = *answer to Putnam 1988 A4*, (p(3) if and only if a holds) and (p(9) if and only if b holds).

[Lean declaration](../PutnamBench/Decade1980A.lean#L728) · `PutnamBench.putnam_1988_a4`

## `putnam_1988_a5`

There is a function f from ℝ to ℝ with the following properties:
- Let x ∈ ℝ with x > 0. Then f(f(x)) = 6 · x − f(x) and f(x) > 0.
- Let g be a function from ℝ to ℝ. Suppose that for every x ∈ ℝ with x > 0, g(g(x)) = 6 · x − g(x) and g(x) > 0. Let x ∈ ℝ with x > 0. Then f(x) = g(x).

[Lean declaration](../PutnamBench/Decade1980A.lean#L742) · `PutnamBench.putnam_1988_a5`

## `putnam_1988_a6`

The following holds if and only if *answer to Putnam 1988 A6* is true:
- Let F and V be types in universes u_1 and u_2, respectively. Assume that F is a *field*. Assume that V is an *additive commutative group*. Assume that *module*(F, V). Suppose that V is *finite dimensional* over F. Let n ∈ ℕ. Let A be an *endomorphism* of V over F. Let evecs ⊆ V. Suppose that n = the *finite dimension* of V over F and evecs ⊆ (the set of elements v of V such that there is an element g of F such that v is an *eigenvector* of A with eigenvalue g) and the *cardinality* of evecs = n + 1 and for every function sevecs from {0, …, n − 1} to V, if (every value of sevecs lies in evecs and the *cardinality* of (the *range* of sevecs) = n), then the family sevecs is *linearly independent* over F. Then there is an element c of F such that A = c • *identity map*.

[Lean declaration](../PutnamBench/Decade1980A.lean#L752) · `PutnamBench.putnam_1988_a6`

## `putnam_1989_a1`

Call a list l of natural numbers alternating if the *length* of l is *odd* and (l[i] = (1 if (i : ℕ) is *even*, and 0 otherwise) for every i ∈ {0, …, (the *length* of l) − 1}).

Then *answer to Putnam 1989 A1* equals the *cardinality* of {p ∈ ℕ : p is *prime* and the digits of p in base 10 from right to left is alternating}.

[Lean declaration](../PutnamBench/Decade1980A.lean#L763) · `PutnamBench.putnam_1989_a1`

## `putnam_1989_a2`

Let a and b be real numbers.

Suppose that a, b > 0.

Then ∫<sub>(0, a)</sub> ∫<sub>(0, b)</sub> exp(max(b<sup>2</sup> · x<sup>2</sup>, a<sup>2</sup> · y<sup>2</sup>)) dy dx = *answer to Putnam 1989 A2*(a, b).

[Lean declaration](../PutnamBench/Decade1980A.lean#L776) · `PutnamBench.putnam_1989_a2`

## `putnam_1989_a3`

Let z ∈ ℂ.

Suppose that 11 · z<sup>10</sup> + 10 · i · z<sup>9</sup> + 10 · i · z − 11 = 0.

Then ‖z‖ = 1.

[Lean declaration](../PutnamBench/Decade1980A.lean#L789) · `PutnamBench.putnam_1989_a3`

## Declarations without a checked reading

- `PutnamBench.putnam_1989_a6`: no checked reading yet (Lean: kernel mismatch: statement mismatch for 'PutnamBench.putnam_1989_a6')

## Labels

Each label in italics stands for one Lean constant. Its words are the project's (`Tables/Labels.tsv`) or, where it gives none, made from the constant's name by a fixed rule. A property of one argument reads “X is *label*”; other labels, functions of one argument among them, read “*label*(X, Y, …)”, with the arguments in Lean's order. Some labels read as a short sentence instead: “X is *equal to* Y” stands for *equal to*(X, Y). Frames.tsv lists these sentences, and the glossary states each definition in the same form. Some functions read as a noun phrase: “the *cardinality* of X” stands for *cardinality*(X). A proof argument that is an assumption of the statement, or that a fixed tactic proves, is not shown: Lean supplies it. Any other proof argument is shown.

| Label | Lean constant |
|---|---|
| *a finite set* | `Set.Finite` |
| *additive commutative group* | `AddCommGroup` |
| *answer to Putnam 1980 A2* | `PutnamBench.putnam_1980_a2_solution` |
| *answer to Putnam 1980 A3* | `PutnamBench.putnam_1980_a3_solution` |
| *answer to Putnam 1980 A6* | `PutnamBench.putnam_1980_a6_solution` |
| *answer to Putnam 1981 A1* | `PutnamBench.putnam_1981_a1_solution` |
| *answer to Putnam 1981 A3* | `PutnamBench.putnam_1981_a3_solution` |
| *answer to Putnam 1981 A5* | `PutnamBench.putnam_1981_a5_solution` |
| *answer to Putnam 1982 A2* | `PutnamBench.putnam_1982_a2_solution` |
| *answer to Putnam 1982 A3* | `PutnamBench.putnam_1982_a3_solution` |
| *answer to Putnam 1982 A6* | `PutnamBench.putnam_1982_a6_solution` |
| *answer to Putnam 1983 A1* | `PutnamBench.putnam_1983_a1_solution` |
| *answer to Putnam 1983 A5* | `PutnamBench.putnam_1983_a5_solution` |
| *answer to Putnam 1983 A6* | `PutnamBench.putnam_1983_a6_solution` |
| *answer to Putnam 1984 A2* | `PutnamBench.putnam_1984_a2_solution` |
| *answer to Putnam 1984 A6* | `PutnamBench.putnam_1984_a6_solution` |
| *answer to Putnam 1985 A3* | `PutnamBench.putnam_1985_a3_solution` |
| *answer to Putnam 1985 A4* | `PutnamBench.putnam_1985_a4_solution` |
| *answer to Putnam 1985 A5* | `PutnamBench.putnam_1985_a5_solution` |
| *answer to Putnam 1986 A1* | `PutnamBench.putnam_1986_a1_solution` |
| *answer to Putnam 1986 A2* | `PutnamBench.putnam_1986_a2_solution` |
| *answer to Putnam 1986 A3* | `PutnamBench.putnam_1986_a3_solution` |
| *answer to Putnam 1986 A6* | `PutnamBench.putnam_1986_a6_solution` |
| *answer to Putnam 1987 A2* | `PutnamBench.putnam_1987_a2_solution` |
| *answer to Putnam 1987 A5* | `PutnamBench.putnam_1987_a5_solution` |
| *answer to Putnam 1987 A6* | `PutnamBench.putnam_1987_a6_solution` |
| *answer to Putnam 1988 A1* | `PutnamBench.putnam_1988_a1_solution` |
| *answer to Putnam 1988 A2* | `PutnamBench.putnam_1988_a2_solution` |
| *answer to Putnam 1988 A3* | `PutnamBench.putnam_1988_a3_solution` |
| *answer to Putnam 1988 A4* | `PutnamBench.putnam_1988_a4_solution` |
| *answer to Putnam 1988 A6* | `PutnamBench.putnam_1988_a6_solution` |
| *answer to Putnam 1989 A1* | `PutnamBench.putnam_1989_a1_solution` |
| *answer to Putnam 1989 A2* | `PutnamBench.putnam_1989_a2_solution` |
| *arctan* | `Real.arctan` |
| *bijectively onto* | `Set.BijOn` |
| *cardinality* | `Set.encard` |
| *cos* | `Real.cos` |
| *degree* | `Polynomial.degree` |
| *derivative* | `deriv` |
| *determinant* | `Matrix.det` |
| *distance* | `Dist.dist` |
| *eigenvector* | `Module.End.HasEigenvector` |
| *endomorphism* | `Module.End` |
| *equal to* | `Eq` |
| *even* | `Even` |
| *false* | `Bool.false` |
| *field* | `Field` |
| *finite dimension* | `Module.finrank` |
| *finite dimensional* | `FiniteDimensional` |
| *first element satisfying* | `List.find?` |
| *five natural numbers answering Putnam 1984 A5* | `PutnamBench.putnam_1984_a5_solution` |
| *floor* | `Nat.floor` |
| *four natural numbers answering Putnam 1985 A1* | `PutnamBench.putnam_1985_a1_solution` |
| *greatest* | `IsGreatest` |
| *identity map* | `LinearMap.id` |
| *if-then-else* | `ite` |
| *lcm* | `Nat.lcm` |
| *least* | `IsLeast` |
| *length* | `List.length` |
| *linear* | `IsLinearMap` |
| *linearly independent* | `LinearIndependent` |
| *module* | `Module` |
| *natural degree* | `Polynomial.natDegree` |
| *number of elements* | `Set.ncard` |
| *odd* | `Odd` |
| *periodic* | `Function.Periodic` |
| *polynomial answer to Putnam 1985 A6* | `PutnamBench.putnam_1985_a6_solution` |
| *polynomial in three variables answering Putnam 1984 A3* | `PutnamBench.putnam_1984_a3_solution` |
| *prime* | `Nat.Prime` |
| *range* | `Set.range` |
| *seven rational numbers answering Putnam 1986 A4* | `PutnamBench.putnam_1986_a4_solution` |
| *sin* | `Real.sin` |
| *some* | `Option.some` |
| *strictly decreasing on* | `StrictAntiOn` |
| *tan* | `Real.tan` |
| *true* | `Bool.true` |
