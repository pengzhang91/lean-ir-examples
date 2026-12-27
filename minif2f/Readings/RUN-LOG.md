# Check log

Written by `reader.py` from the saved pages; do not edit.

- TestAIMEIMO: 35/35 readings checked; 38093/38093 random trees recovered
- TestAMC: 44/45 readings checked; 1 without a reading; 4377/4377 random trees recovered
- TestAlgebra1: 34/35 readings checked; 1 without a reading; 3374/3374 random trees recovered
- TestAlgebra2: 34/35 readings checked; 1 without a reading; 3381/3381 random trees recovered
- TestNumberTheory1: 30/30 readings checked; 2984/2984 random trees recovered
- TestNumberTheory2: 30/30 readings checked; 2984/2984 random trees recovered
- TestCustom: 34/34 readings checked; 3373/3373 random trees recovered
- ValidAIMEIMO: 35/35 readings checked; 3485/3485 random trees recovered
- ValidAMC: 49/49 readings checked; 4874/4874 random trees recovered
- ValidAlgebra1: 35/36 readings checked; 1 without a reading; 3477/3477 random trees recovered
- ValidAlgebra2: 34/35 readings checked; 1 without a reading; 3380/3380 random trees recovered
- ValidNumberTheory1: 33/33 readings checked; 3283/3283 random trees recovered
- ValidNumberTheory2: 32/33 readings checked; 1 without a reading; 3184/3184 random trees recovered
- ValidCustom: 34/34 readings checked; 3370/3370 random trees recovered

Lean environment (Lean's version, the packages and every compiled file): `6343c499acf2337d2bbd13dbf1de8a90bceba8c472b2f0235abff869ee581a1b`

## TestAIMEIMO

SHA-256 of the checked page: `0307c15c9d0be6c97c6a62af0bb30431fceb80ad168c74724feac20b3fab291b`
SHA-256 of the Lean files that declare its statements: `af4049faf664e001b9233f93944afd1ab32892592c2a5fa2d1969cc0859936ee`

### aime_1983_p1 · `MiniF2F.Test.aime_1983_p1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y z w : ℕ ) , let L := ( Real.log w ) ; ∀ ( _ : ( ( x > 1 ) ∧ ( y > 1 ) ∧ ( z > 1 ) ) ) , ∀ ( _ : ( 0 ≤ w ) ) , ∀ ( _ : ( ( L / ( Real.log x ) ) = 24 ) ) , ∀ ( _ : ( ( L / ( Real.log y ) ) = 40 ) ) , ∀ ( _ : ( ( L / ( Real.log ( ( x * y ) * z ) ) ) = 12 ) ) , ( ( L / ( Real.log z ) ) = 60 )
```

### aime_1983_p2 · `MiniF2F.Test.aime_1983_p2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ℝ ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ( 0 < p ) ∧ ( p < 15 ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( ( abs ( x - p ) ) + ( abs ( x - 15 ) ) ) + ( abs ( ( x - p ) - 15 ) ) ) ) ) ) , ( IsLeast ( Set.image f ( Set.Icc p 15 ) ) 15 )
```

### aime_1983_p3 · `MiniF2F.Test.aime_1983_p3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( ( x ^ 2 ) + ( ( 18 * x ) + 30 ) ) - ( 2 * ( Real.sqrt ( ( x ^ 2 ) + ( ( 18 * x ) + 45 ) ) ) ) ) ) ) ) , ∀ ( h₁ : ( Fintype ( ↥ ( Set.preimage f ( { 0 } ) ) ) ) ) , ( ( ∏ x ∈ ( Set.toFinset ( Set.preimage f ( { 0 } ) ) ) , x ) = 20 )
```

### aime_1984_p1 · `MiniF2F.Test.aime_1984_p1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( u : ( ℕ → ℚ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( u ( n + 1 ) ) = ( ( u n ) + 1 ) ) ) ) , ∀ ( _ : ( ( ∑ k ∈ ( Finset.range ( 97 + 1 ) ) , ( u ( k + 1 ) ) ) = 137 ) ) , ( ( ∑ k ∈ ( Finset.range ( 48 + 1 ) ) , ( u ( 2 * ( k + 1 ) ) ) ) = 93 )
```

### aime_1984_p7 · `MiniF2F.Test.aime_1984_p7`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℤ → ℤ ) ) , ∀ ( _ : ( ∀ n : ℤ , ∀ ( _ : ( 1000 ≤ n ) ) , ( ( f n ) = ( n - 3 ) ) ) ) , ∀ ( _ : ( ∀ n : ℤ , ∀ ( _ : ( n < 1000 ) ) , ( ( f n ) = ( f ( f ( n + 5 ) ) ) ) ) ) , ( ( f 84 ) = 997 )
```

### aime_1987_p5 · `MiniF2F.Test.aime_1987_p5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℤ ) , ∀ ( _ : ( ( ( y ^ 2 ) + ( 3 * ( ( x ^ 2 ) * ( y ^ 2 ) ) ) ) = ( ( 30 * ( x ^ 2 ) ) + 517 ) ) ) , ( ( 3 * ( ( x ^ 2 ) * ( y ^ 2 ) ) ) = 588 )
```

### aime_1988_p8 · `MiniF2F.Test.aime_1988_p8`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℕ → ( ℕ → ℝ ) ) ) , ∀ ( _ : ( ∀ x : ℕ , ∀ ( _ : ( 0 < x ) ) , ( ( f x x ) = x ) ) ) , ∀ ( _ : ( ∀ ( x y : ℕ ) , ( ∀ ( _ : ( ( x > 0 ) ∧ ( y > 0 ) ) ) , ( ( f x y ) = ( f y x ) ) ) ) ) , ∀ ( _ : ( ∀ ( x y : ℕ ) , ( ∀ ( _ : ( ( x > 0 ) ∧ ( y > 0 ) ) ) , ( ( ( x + y ) * ( f x y ) ) = ( y * ( f x ( x + y ) ) ) ) ) ) ) , ( ( f 14 52 ) = 364 )
```

### aime_1989_p8 · `MiniF2F.Test.aime_1989_p8`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c d e f g : ℝ ) , ∀ ( _ : ( ( ( ( ( ( ( a + ( 4 * b ) ) + ( 9 * c ) ) + ( 16 * d ) ) + ( 25 * e ) ) + ( 36 * f ) ) + ( 49 * g ) ) = 1 ) ) , ∀ ( _ : ( ( ( ( ( ( ( ( 4 * a ) + ( 9 * b ) ) + ( 16 * c ) ) + ( 25 * d ) ) + ( 36 * e ) ) + ( 49 * f ) ) + ( 64 * g ) ) = 12 ) ) , ∀ ( _ : ( ( ( ( ( ( ( ( 9 * a ) + ( 16 * b ) ) + ( 25 * c ) ) + ( 36 * d ) ) + ( 49 * e ) ) + ( 64 * f ) ) + ( 81 * g ) ) = 123 ) ) , ( ( ( ( ( ( ( ( 16 * a ) + ( 25 * b ) ) + ( 36 * c ) ) + ( 49 * d ) ) + ( 64 * e ) ) + ( 81 * f ) ) + ( 100 * g ) ) = 334 )
```

### aime_1990_p4 · `MiniF2F.Test.aime_1990_p4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( 0 < x ) ) , ∀ ( _ : ( ( ( ( x ^ 2 ) - ( 10 * x ) ) - 29 ) ≠ 0 ) ) , ∀ ( _ : ( ( ( ( x ^ 2 ) - ( 10 * x ) ) - 45 ) ≠ 0 ) ) , ∀ ( _ : ( ( ( ( x ^ 2 ) - ( 10 * x ) ) - 69 ) ≠ 0 ) ) , ∀ ( _ : ( ( ( ( 1 / ( ( ( x ^ 2 ) - ( 10 * x ) ) - 29 ) ) + ( 1 / ( ( ( x ^ 2 ) - ( 10 * x ) ) - 45 ) ) ) - ( 2 / ( ( ( x ^ 2 ) - ( 10 * x ) ) - 69 ) ) ) = 0 ) ) , ( x = 13 )
```

### aime_1990_p15 · `MiniF2F.Test.aime_1990_p15`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b x y : ℝ ) , ∀ ( _ : ( ( ( a * x ) + ( b * y ) ) = 3 ) ) , ∀ ( _ : ( ( ( a * ( x ^ 2 ) ) + ( b * ( y ^ 2 ) ) ) = 7 ) ) , ∀ ( _ : ( ( ( a * ( x ^ 3 ) ) + ( b * ( y ^ 3 ) ) ) = 16 ) ) , ∀ ( _ : ( ( ( a * ( x ^ 4 ) ) + ( b * ( y ^ 4 ) ) ) = 42 ) ) , ( ( ( a * ( x ^ 5 ) ) + ( b * ( y ^ 5 ) ) ) = 20 )
```

### aime_1991_p9 · `MiniF2F.Test.aime_1991_p9`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( m : ℚ ) , ∀ ( _ : ( ( ( 1 / ( Real.cos x ) ) + ( Real.tan x ) ) = ( 22 / 7 ) ) ) , ∀ ( _ : ( ( ( 1 / ( Real.sin x ) ) + ( 1 / ( Real.tan x ) ) ) = ( Rat.cast m ) ) ) , ( ( ( Rat.den m ) + ( Rat.num m ) ) = 44 )
```

### aime_1994_p3 · `MiniF2F.Test.aime_1994_p3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℤ → ℤ ) ) , ∀ ( _ : ( ∀ x : ℤ , ( ( ( f x ) + ( f ( x - 1 ) ) ) = ( x ^ 2 ) ) ) ) , ∀ ( _ : ( ( f 19 ) = 94 ) ) , ( ( ( f 94 ) % 1000 ) = 561 )
```

### aime_1995_p7 · `MiniF2F.Test.aime_1995_p7`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k m n : ℕ ) , ∀ ( t : ℝ ) , ∀ ( _ : ( ( k > 0 ) ∧ ( m > 0 ) ∧ ( n > 0 ) ) ) , ∀ ( _ : ( ( Nat.gcd m n ) = 1 ) ) , ∀ ( _ : ( ( ( 1 + ( Real.sin t ) ) * ( 1 + ( Real.cos t ) ) ) = ( 5 / 4 ) ) ) , ∀ ( _ : ( ( ( 1 - ( Real.sin t ) ) * ( 1 - ( Real.cos t ) ) ) = ( ( m / n ) - ( Real.sqrt k ) ) ) ) , ( ( ( k + m ) + n ) = 27 )
```

### aime_1997_p9 · `MiniF2F.Test.aime_1997_p9`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℝ ) , ∀ ( _ : ( 0 < a ) ) , ∀ ( _ : ( ( ( 1 / a ) - ( Int.floor ( 1 / a ) ) ) = ( ( a ^ 2 ) - ( Int.floor ( a ^ 2 ) ) ) ) ) , ∀ ( _ : ( 2 < ( a ^ 2 ) ) ) , ∀ ( _ : ( ( a ^ 2 ) < 3 ) ) , ( ( ( a ^ 12 ) - ( 144 * ( 1 / a ) ) ) = 233 )
```

### aime_1999_p11 · `MiniF2F.Test.aime_1999_p11`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m : ℚ ) , ∀ ( _ : ( 0 < m ) ) , ∀ ( _ : ( ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) 35 , ( Real.sin ( ( ( 5 * ( k : ℝ ) ) * Real.pi ) / 180 ) ) ) = ( Real.tan ( ( ( Rat.cast m ) * Real.pi ) / 180 ) ) ) ) , ∀ ( _ : ( ( ( ( Rat.num m ) / ( Rat.den m ) ) : ℝ ) < ( 90 : ℝ ) ) ) , ( ( ( ( Rat.den m ) + ( Rat.num m ) ) : ℤ ) = ( 177 : ℤ ) )
```

### imo_1959_p1 · `MiniF2F.Test.imo_1959_p1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ( ( Nat.gcd ( ( 21 * n ) + 4 ) ( ( 14 * n ) + 3 ) ) = 1 )
```

### imo_1960_p2 · `MiniF2F.Test.imo_1960_p2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { x : ℝ | ( ( 0 ≤ ( 1 + ( 2 * x ) ) ) ∧ ( ( ( ( 1 - ( Real.sqrt ( 1 + ( 2 * x ) ) ) ) ^ 2 ) ≠ 0 ) ∧ ( ( ( 4 * ( x ^ 2 ) ) / ( ( 1 - ( Real.sqrt ( 1 + ( 2 * x ) ) ) ) ^ 2 ) ) < ( ( 2 * x ) + 9 ) ) ) ) } = ( ( Set.Ico ( - ( 1 / 2 ) ) ( 45 / 8 ) ) \ ( { 0 } ) ) )
```

### imo_1962_p2 · `MiniF2F.Test.imo_1962_p2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { x : ℝ | ( ( 0 ≤ ( 3 - x ) ) ∧ ( ( 0 ≤ ( x + 1 ) ) ∧ ( ( 1 / 2 ) < ( ( Real.sqrt ( 3 - x ) ) - ( Real.sqrt ( x + 1 ) ) ) ) ) ) } = ( Set.Ico ( - 1 ) ( 1 - ( ( Real.sqrt 31 ) / 8 ) ) ) )
```

### imo_1963_p5 · `MiniF2F.Test.imo_1963_p5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( Real.cos ( Real.pi / 7 ) ) - ( Real.cos ( ( 2 * Real.pi ) / 7 ) ) ) + ( Real.cos ( ( 3 * Real.pi ) / 7 ) ) ) = ( 1 / 2 ) )
```

### imo_1964_p2 · `MiniF2F.Test.imo_1964_p2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℝ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ) ) , ∀ ( _ : ( c < ( a + b ) ) ) , ∀ ( _ : ( b < ( a + c ) ) ) , ∀ ( _ : ( a < ( b + c ) ) ) , ( ( ( ( ( a ^ 2 ) * ( ( b + c ) - a ) ) + ( ( b ^ 2 ) * ( ( c + a ) - b ) ) ) + ( ( c ^ 2 ) * ( ( a + b ) - c ) ) ) ≤ ( ( ( 3 * a ) * b ) * c ) )
```

### imo_1965_p2 · `MiniF2F.Test.imo_1965_p2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y z : ℝ ) , ∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( 0 < ( a 0 ) ) ∧ ( ( 0 < ( a 4 ) ) ∧ ( 0 < ( a 8 ) ) ) ) ) , ∀ ( _ : ( ( ( a 1 ) < 0 ) ∧ ( ( a 2 ) < 0 ) ) ) , ∀ ( _ : ( ( ( a 3 ) < 0 ) ∧ ( ( a 5 ) < 0 ) ) ) , ∀ ( _ : ( ( ( a 6 ) < 0 ) ∧ ( ( a 7 ) < 0 ) ) ) , ∀ ( _ : ( 0 < ( ( ( a 0 ) + ( a 1 ) ) + ( a 2 ) ) ) ) , ∀ ( _ : ( 0 < ( ( ( a 3 ) + ( a 4 ) ) + ( a 5 ) ) ) ) , ∀ ( _ : ( 0 < ( ( ( a 6 ) + ( a 7 ) ) + ( a 8 ) ) ) ) , ∀ ( _ : ( ( ( ( ( a 0 ) * x ) + ( ( a 1 ) * y ) ) + ( ( a 2 ) * z ) ) = 0 ) ) , ∀ ( _ : ( ( ( ( ( a 3 ) * x ) + ( ( a 4 ) * y ) ) + ( ( a 5 ) * z ) ) = 0 ) ) , ∀ ( _ : ( ( ( ( ( a 6 ) * x ) + ( ( a 7 ) * y ) ) + ( ( a 8 ) * z ) ) = 0 ) ) , ( ( ( x = 0 ) ) ∧ ( ( y = 0 ) ) ∧ ( ( z = 0 ) ) )
```

### imo_1968_p5_1 · `MiniF2F.Test.imo_1968_p5_1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℝ ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( 0 < a ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f ( x + a ) ) = ( ( 1 / 2 ) + ( Real.sqrt ( ( f x ) - ( ( f x ) ^ 2 ) ) ) ) ) ) ) , ( ∃ b : ℝ , ( ( b > 0 ) ) ∧ ( ( ∀ x : ℝ , ( ( f ( x + b ) ) = ( f x ) ) ) ) )
```

### imo_1969_p2 · `MiniF2F.Test.imo_1969_p2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m n : ℝ ) , ∀ ( k : ℕ ) , ∀ ( a : ( ℕ → ℝ ) ) , ∀ ( y : ( ℝ → ℝ ) ) , ∀ ( _ : ( 0 < k ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( y x ) = ( ∑ i ∈ ( Finset.range k ) , ( ( Real.cos ( ( a i ) + x ) ) / ( 2 ^ i ) ) ) ) ) ) , ∀ ( _ : ( ( y m ) = 0 ) ) , ∀ ( _ : ( ( y n ) = 0 ) ) , ( ∃ t : ℤ , ( ( m - n ) = ( t * Real.pi ) ) )
```

### imo_1974_p3 · `MiniF2F.Test.imo_1974_p3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ( ¬ ( ( 5 ∣ ( ∑ k ∈ ( Finset.range ( n + 1 ) ) , ( ( Nat.choose ( ( 2 * n ) + 1 ) ( ( 2 * k ) + 1 ) ) * ( 2 ^ ( 3 * k ) ) ) ) ) ) )
```

### imo_1977_p6 · `MiniF2F.Test.imo_1977_p6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( 0 < ( f n ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( 0 < n ) ) , ( ( f ( f n ) ) < ( f ( n + 1 ) ) ) ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ( ( f n ) = n )
```

### imo_1981_p6 · `MiniF2F.Test.imo_1981_p6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℕ → ( ℕ → ℕ ) ) ) , ∀ ( _ : ( ∀ y : ℕ , ( ( f 0 y ) = ( y + 1 ) ) ) ) , ∀ ( _ : ( ∀ x : ℕ , ( ( f ( x + 1 ) 0 ) = ( f x 1 ) ) ) ) , ∀ ( _ : ( ∀ ( x y : ℕ ) , ( ( f ( x + 1 ) ( y + 1 ) ) = ( f x ( f ( x + 1 ) y ) ) ) ) ) , ∀ ( y : ℕ ) , ( ( f 4 ( y + 1 ) ) = ( IRStatement.natSub ( 2 ^ ( ( f 4 y ) + 3 ) ) 3 ) )
```

### imo_1982_p1 · `MiniF2F.Test.imo_1982_p1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ ( m n : ℕ ) , ( ∀ ( _ : ( ( m > 0 ) ∧ ( n > 0 ) ) ) , ( ( ( ( ( ( f ( m + n ) ) - ( f m ) ) - ( f n ) ) : ℤ ) = ( 0 : ℤ ) ) ∨ ( ( ( ( ( f ( m + n ) ) - ( f m ) ) - ( f n ) ) : ℤ ) = ( 1 : ℤ ) ) ) ) ) ) , ∀ ( _ : ( ( f 2 ) = 0 ) ) , ∀ ( _ : ( 0 < ( f 3 ) ) ) , ∀ ( _ : ( ( f 9999 ) = 3333 ) ) , ( ( f 1982 ) = 660 )
```

### imo_1983_p6 · `MiniF2F.Test.imo_1983_p6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℝ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ) ) , ∀ ( _ : ( c < ( a + b ) ) ) , ∀ ( _ : ( b < ( a + c ) ) ) , ∀ ( _ : ( a < ( b + c ) ) ) , ( 0 ≤ ( ( ( ( ( a ^ 2 ) * b ) * ( a - b ) ) + ( ( ( b ^ 2 ) * c ) * ( b - c ) ) ) + ( ( ( c ^ 2 ) * a ) * ( c - a ) ) ) )
```

### imo_1984_p6 · `MiniF2F.Test.imo_1984_p6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c d k m : ℕ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ∧ ( d > 0 ) ) ) , ∀ ( _ : ( ( Odd a ) ∧ ( ( Odd b ) ∧ ( ( Odd c ) ∧ ( Odd d ) ) ) ) ) , ∀ ( _ : ( ( a < b ) ∧ ( b < c ) ∧ ( c < d ) ) ) , ∀ ( _ : ( ( a * d ) = ( b * c ) ) ) , ∀ ( _ : ( ( a + d ) = ( 2 ^ k ) ) ) , ∀ ( _ : ( ( b + c ) = ( 2 ^ m ) ) ) , ( a = 1 )
```

### imo_1985_p6 · `MiniF2F.Test.imo_1985_p6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℕ → ( NNReal → ℝ ) ) ) , ∀ ( _ : ( ∀ x : NNReal , ( ( f 1 x ) = ( NNReal.toReal x ) ) ) ) , ∀ ( _ : ( ∀ x : NNReal , ( ∀ n : ℕ , ( ( f ( n + 1 ) x ) = ( ( f n x ) * ( ( f n x ) + ( 1 / n ) ) ) ) ) ) ) , ( ExistsUnique ( fun a => ( ∀ n : ℕ , ∀ ( _ : ( 0 < n ) ) , ( ( 0 < ( f n a ) ) ∧ ( ( f n a ) < ( f ( n + 1 ) a ) ) ∧ ( ( f ( n + 1 ) a ) < 1 ) ) ) ) )
```

### imo_1992_p1 · `MiniF2F.Test.imo_1992_p1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { p : ( ℤ × ( ℤ × ℤ )) | ( ∃ p_1 q r : ℤ , ∃ ( _ : ( ( 1 < p_1 ) ∧ ( p_1 < q ) ∧ ( q < r ) ) ) , ∃ ( _ : ( ( ( ( p_1 - 1 ) * ( q - 1 ) ) * ( r - 1 ) ) ∣ ( ( ( p_1 * q ) * r ) - 1 ) ) ) , ( ( p_1 , q , r ) = p ) ) } = { ( 2 , 4 , 8 ) , ( 3 , 5 , 15 ) } )
```

### imo_1997_p5 · `MiniF2F.Test.imo_1997_p5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { p : ( ℕ × ℕ ) | ( ∃ x y : ℕ , ∃ ( _ : ( ( x > 0 ) ∧ ( y > 0 ) ) ) , ∃ ( _ : ( ( x ^ ( y ^ 2 ) ) = ( y ^ x ) ) ) , ( ( x , y ) = p ) ) } = { ( 1 , 1 ) , ( 16 , 2 ) , ( 27 , 3 ) } )
```

### imo_2001_p6 · `MiniF2F.Test.imo_2001_p6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c d : ℤ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ∧ ( d > 0 ) ) ) , ∀ ( _ : ( d < c ) ) , ∀ ( _ : ( c < b ) ) , ∀ ( _ : ( b < a ) ) , ∀ ( _ : ( ( ( a * c ) + ( b * d ) ) = ( ( ( ( b + d ) + a ) - c ) * ( ( ( b + d ) - a ) + c ) ) ) ) , ( ¬ ( Prime ( ( a * b ) + ( c * d ) ) ) )
```

### imo_2019_p1 · `MiniF2F.Test.imo_2019_p1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℤ → ℤ ) ) , ( ∀ ( a b : ℤ ) , ( ( ( f ( 2 * a ) ) + ( 2 * ( f b ) ) ) = ( f ( f ( a + b ) ) ) ) ) ↔ ( ∀ ( z : ℤ ) , ( ( ( f z ) = 0 ) ) ∨ ( depends_only% [ f , z ] ( ∃ c : ℤ , ∀ ( z_1 : ℤ ) , ( ( f z_1 ) = ( ( 2 * z_1 ) + c ) ) ) ) )
```

### imoshortlist_2007_algebra_p6 · `MiniF2F.Test.imoshortlist_2007_algebra_p6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → NNReal ) ) , ∀ ( _ : ( ( ∑ x ∈ ( Finset.range ( 99 + 1 ) ) , ( ( a ( x + 1 ) ) ^ 2 ) ) = 1 ) ) , ( ( ( ∑ x ∈ ( Finset.range ( 98 + 1 ) ) , ( ( ( a ( x + 1 ) ) ^ 2 ) * ( a ( x + 2 ) ) ) ) + ( ( ( a 100 ) ^ 2 ) * ( a 1 ) ) ) < ( 12 / 25 ) )
```

Grammar regression for TestAIMEIMO: 38093/38093 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## TestAMC

SHA-256 of the checked page: `e2d3b4c9139fe919f16f023496436293143a84720e8a7cb387eaa634513b49eb`
SHA-256 of the Lean files that declare its statements: `af4049faf664e001b9233f93944afd1ab32892592c2a5fa2d1969cc0859936ee`

### amc12_2000_p1 · `MiniF2F.Test.amc12_2000_p1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsGreatest { x : ℕ | ( ∃ i m o : ℕ , ∃ ( _ : ( ( i ≠ 0 ) ∧ ( ( m ≠ 0 ) ∧ ( ( o ≠ 0 ) ∧ ( ( i ≠ m ) ∧ ( ( i ≠ o ) ∧ ( m ≠ o ) ) ) ) ) ) ) , ∃ ( _ : ( ( ( i * m ) * o ) = 2001 ) ) , ( ( ( i + m ) + o ) = x ) ) } 671 )
```

### amc12_2000_p6 · `MiniF2F.Test.amc12_2000_p6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p q : ℕ ) , ∀ ( _ : ( ( Nat.Prime p ) ∧ ( Nat.Prime q ) ) ) , ∀ ( _ : ( ( 4 ≤ p ) ∧ ( p ≤ 18 ) ) ) , ∀ ( _ : ( ( 4 ≤ q ) ∧ ( q ≤ 18 ) ) ) , ( ( ( ( p * q ) - ( p + q ) ) : ℤ ) ≠ ( 194 : ℤ ) )
```

### amc12_2000_p12 · `MiniF2F.Test.amc12_2000_p12`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsGreatest { x : ℕ | ( ∃ a m c : ℕ , ∃ ( _ : ( ( ( a + m ) + c ) = 12 ) ) , ( ( ( ( ( ( a * m ) * c ) + ( a * m ) ) + ( m * c ) ) + ( a * c ) ) = x ) ) } 112 )
```

### amc12_2000_p20 · `MiniF2F.Test.amc12_2000_p20`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y z : ℝ ) , ∀ ( _ : ( ( x > 0 ) ∧ ( y > 0 ) ∧ ( z > 0 ) ) ) , ∀ ( _ : ( ( x + ( 1 / y ) ) = 4 ) ) , ∀ ( _ : ( ( y + ( 1 / z ) ) = 1 ) ) , ∀ ( _ : ( ( z + ( 1 / x ) ) = ( 7 / 3 ) ) ) , ( ( ( x * y ) * z ) = 1 )
```

### amc12_2001_p5 · `MiniF2F.Test.amc12_2001_p5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∏ a ∈ ( Finset.filter ( fun x => ( ¬ ( Even x ) ) ) ( Finset.range ( 9999 + 1 ) ) ) , a ) = ( IRStatement.natDiv ( Nat.factorial 10000 ) ( ( 2 ^ 5000 ) * ( Nat.factorial 5000 ) ) ) )
```

### amc12_2001_p21 · `MiniF2F.Test.amc12_2001_p21`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c d : ℕ ) , ∀ ( _ : ( ( ( ( a * b ) * c ) * d ) = ( Nat.factorial 8 ) ) ) , ∀ ( _ : ( ( ( ( a * b ) + a ) + b ) = 524 ) ) , ∀ ( _ : ( ( ( ( b * c ) + b ) + c ) = 146 ) ) , ∀ ( _ : ( ( ( ( c * d ) + c ) + d ) = 104 ) ) , ( ( ( a - d ) : ℤ ) = ( 10 : ℤ ) )
```

### amc12a_2002_p6 · `MiniF2F.Test.amc12a_2002_p6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ( ∃ m : ℕ , ( ( m > n ) ) ∧ ( ( ∃ p : ℕ , ( ( m * p ) ≤ ( m + p ) ) ) ) )
```

### amc12a_2002_p13 · `MiniF2F.Test.amc12a_2002_p13`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ) ) , ∀ ( _ : ( a ≠ b ) ) , ∀ ( _ : ( ( abs ( a - ( 1 / a ) ) ) = 1 ) ) , ∀ ( _ : ( ( abs ( b - ( 1 / b ) ) ) = 1 ) ) , ( ( a + b ) = ( Real.sqrt 5 ) )
```

### amc12a_2003_p5 · `MiniF2F.Test.amc12a_2003_p5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A M C : ℕ ) , ∀ ( _ : ( ( A ≤ 9 ) ∧ ( M ≤ 9 ) ∧ ( C ≤ 9 ) ) ) , ∀ ( _ : ( ( ( Nat.ofDigits 10 [ 0 , 1 , C , M , A ] ) + ( Nat.ofDigits 10 [ 2 , 1 , C , M , A ] ) ) = 123422 ) ) , ( ( ( A + M ) + C ) = 14 )
```

### amc12a_2003_p23 · `MiniF2F.Test.amc12a_2003_p23`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℕ ) ) , ∀ ( _ : ( ∀ k : ℕ , ( ( k ∈ S ) ↔ ( ( 0 < k ) ∧ ( ( k * k ) ∣ ( ∏ i ∈ Finset.Icc ( 1 : ℕ ) 9 , ( Nat.factorial i ) ) ) ) ) ) ) , ( ( Finset.card S ) = 672 )
```

### amc12a_2008_p25 · `MiniF2F.Test.amc12a_2008_p25`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( a ( n + 1 ) ) = ( ( ( Real.sqrt 3 ) * ( a n ) ) - ( b n ) ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( b ( n + 1 ) ) = ( ( ( Real.sqrt 3 ) * ( b n ) ) + ( a n ) ) ) ) ) , ∀ ( _ : ( ( a 100 ) = 2 ) ) , ∀ ( _ : ( ( b 100 ) = 4 ) ) , ( ( ( a 1 ) + ( b 1 ) ) = ( 1 / ( 2 ^ 98 ) ) )
```

### amc12a_2009_p6 · `MiniF2F.Test.amc12a_2009_p6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m n p q : ℝ ) , ∀ ( _ : ( p = ( 2 ^ m ) ) ) , ∀ ( _ : ( q = ( 3 ^ n ) ) ) , ( ( ( p ^ ( 2 * n ) ) * ( q ^ m ) ) = ( 12 ^ ( m * n ) ) )
```

### amc12a_2009_p7 · `MiniF2F.Test.amc12a_2009_p7`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( n : ℕ ) , ∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ m : ℕ , ( ( ( a ( m + 1 ) ) - ( a m ) ) = ( ( a ( m + 2 ) ) - ( a ( m + 1 ) ) ) ) ) ) , ∀ ( _ : ( ( a 1 ) = ( ( 2 * x ) - 3 ) ) ) , ∀ ( _ : ( ( a 2 ) = ( ( 5 * x ) - 11 ) ) ) , ∀ ( _ : ( ( a 3 ) = ( ( 3 * x ) + 1 ) ) ) , ∀ ( _ : ( ( a n ) = 2009 ) ) , ( n = 502 )
```

### amc12a_2013_p4 · `MiniF2F.Test.amc12a_2013_p4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( ( 2 ^ 2014 ) + ( 2 ^ 2012 ) ) / ( ( 2 ^ 2014 ) - ( 2 ^ 2012 ) ) ) : ℝ ) = ( ( 5 / 3 ) : ℝ ) )
```

### amc12a_2019_p12 · `MiniF2F.Test.amc12a_2019_p12`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( _ : ( ( x ≠ 1 ) ∧ ( y ≠ 1 ) ) ) , ∀ ( _ : ( ( ( Real.log x ) / ( Real.log 2 ) ) = ( ( Real.log 16 ) / ( Real.log y ) ) ) ) , ∀ ( _ : ( ( x * y ) = 64 ) ) , ( ( ( ( Real.log ( x / y ) ) / ( Real.log 2 ) ) ^ 2 ) = 20 )
```

### amc12a_2020_p4 · `MiniF2F.Test.amc12a_2020_p4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( n ∈ S ) ↔ ( ( 1000 ≤ n ) ∧ ( n ≤ 9999 ) ∧ ( ( ∀ d ∈ ( Nat.digits 10 n ) , ( Even d ) ) ∧ ( 5 ∣ n ) ) ) ) ) ) , ( ( Finset.card S ) = 100 )
```

### amc12a_2020_p9 · `MiniF2F.Test.amc12a_2020_p9`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( x ∈ S ) ↔ ( ( 0 ≤ x ) ∧ ( x ≤ ( 2 * Real.pi ) ) ∧ ( ( Real.tan ( 2 * x ) ) = ( Real.cos ( x / 2 ) ) ) ) ) ) ) , ( ( Finset.card S ) = 5 )
```

### amc12a_2020_p10 · `MiniF2F.Test.amc12a_2020_p10`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 1 < n ) ) , ∀ ( _ : ( ( Real.logb 2 ( Real.logb 16 n ) ) = ( Real.logb 4 ( Real.logb 4 n ) ) ) ) , ( ( List.sum ( Nat.digits 10 n ) ) = 13 )
```

### amc12a_2020_p15 · `MiniF2F.Test.amc12a_2020_p15`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsGreatest { r : ℝ | ( ∃ a b : ℂ , ∃ ( _ : ( ( ( a ^ 3 ) - 8 ) = 0 ) ) , ∃ ( _ : ( ( ( ( ( b ^ 3 ) - ( 8 * ( b ^ 2 ) ) ) - ( 8 * b ) ) + 64 ) = 0 ) ) , ( ( Norm.norm ( a - b ) ) = r ) ) } ( 2 * ( Real.sqrt 21 ) ) )
```

### amc12a_2020_p25 · `MiniF2F.Test.amc12a_2020_p25`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℚ ) , ∀ ( S : ( Finset ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( x ∈ S ) ↔ ( ( ( Int.floor x ) * ( x - ( Int.floor x ) ) ) = ( ( Rat.cast a ) * ( x ^ 2 ) ) ) ) ) ) , ∀ ( _ : ( ( ∑ k ∈ S , k ) = 420 ) ) , ( ( ( Rat.den a ) + ( Rat.num a ) ) = 929 )
```

### amc12a_2021_p3 · `MiniF2F.Test.amc12a_2021_p3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℕ ) , ∀ ( _ : ( ( x + y ) = 17402 ) ) , ∀ ( _ : ( 10 ∣ x ) ) , ∀ ( _ : ( ( IRStatement.natDiv x 10 ) = y ) ) , ( ( ( x - y ) : ℤ ) = ( 14238 : ℤ ) )
```

### amc12a_2021_p8 · `MiniF2F.Test.amc12a_2021_p8`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( d : ( ℕ → ℕ ) ) , ∀ ( _ : ( ( d 0 ) = 0 ) ) , ∀ ( _ : ( ( d 1 ) = 0 ) ) , ∀ ( _ : ( ( d 2 ) = 1 ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 3 ≤ n → ( ( d n ) = ( ( d ( IRStatement.natSub n 1 ) ) + ( d ( IRStatement.natSub n 3 ) ) ) ) ) ) , ( ( ( Even ( d 2021 ) ) ) ∧ ( ( Odd ( d 2022 ) ) ) ∧ ( ( Even ( d 2023 ) ) ) )
```

### amc12a_2021_p9 · `MiniF2F.Test.amc12a_2021_p9`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∏ k ∈ ( Finset.range ( 6 + 1 ) ) , ( ( 2 ^ ( 2 ^ k ) ) + ( 3 ^ ( 2 ^ k ) ) ) ) = ( IRStatement.natSub ( 3 ^ 128 ) ( 2 ^ 128 ) ) )
```

### amc12a_2021_p12 · `MiniF2F.Test.amc12a_2021_p12`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c d : ℝ ) , ∀ ( f : ( ℂ → ℂ ) ) , ∀ ( _ : ( ∀ z : ℂ , ( ( f z ) = ( ( ( ( ( ( ( z ^ 6 ) - ( 10 * ( z ^ 5 ) ) ) + ( a * ( z ^ 4 ) ) ) + ( b * ( z ^ 3 ) ) ) + ( c * ( z ^ 2 ) ) ) + ( d * z ) ) + 16 ) ) ) ) , ∀ ( _ : ( ∀ z : ℂ , ( ∀ ( _ : ( ( f z ) = 0 ) ) , ( ( ( Complex.im z ) = 0 ) ∧ ( ( 0 < ( Complex.re z ) ) ∧ ( ( Int.floor ( Complex.re z ) ) = ( Complex.re z ) ) ) ) ) ) ) , ( b = ( - 88 ) )
```

### amc12a_2021_p14 · `MiniF2F.Test.amc12a_2021_p14`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) 20 , ( Real.logb ( 5 ^ k ) ( 3 ^ ( k ^ 2 ) ) ) ) * ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) 100 , ( Real.logb ( 9 ^ k ) ( 25 ^ k ) ) ) ) = 21000 )
```

### amc12a_2021_p18 · `MiniF2F.Test.amc12a_2021_p18`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℚ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℚ , ∀ ( _ : ( x > 0 ) ) , ( ∀ y : ℚ , ∀ ( _ : ( y > 0 ) ) , ( ( f ( x * y ) ) = ( ( f x ) + ( f y ) ) ) ) ) ) , ∀ ( _ : ( ∀ p : ℕ , ( ∀ ( _ : ( Nat.Prime p ) ) , ( ( f p ) = p ) ) ) ) , ( ( f ( 25 / 11 ) ) < 0 )
```

### amc12a_2021_p19 · `MiniF2F.Test.amc12a_2021_p19`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( x ∈ S ) ↔ ( ( 0 ≤ x ) ∧ ( x ≤ Real.pi ) ∧ ( ( Real.sin ( ( Real.pi / 2 ) * ( Real.cos x ) ) ) = ( Real.cos ( ( Real.pi / 2 ) * ( Real.sin x ) ) ) ) ) ) ) ) , ( ( Finset.card S ) = 2 )
```

### amc12a_2021_p22 · `MiniF2F.Test.amc12a_2021_p22`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℝ ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( ( ( x ^ 3 ) + ( a * ( x ^ 2 ) ) ) + ( b * x ) ) + c ) ) ) ) , ∀ ( _ : ( ( Set.preimage f ( { 0 } ) ) = { ( Real.cos ( ( 2 * Real.pi ) / 7 ) ) , ( Real.cos ( ( 4 * Real.pi ) / 7 ) ) , ( Real.cos ( ( 6 * Real.pi ) / 7 ) ) } ) ) , ( ( ( a * b ) * c ) = ( 1 / 32 ) )
```

### amc12a_2021_p25 · `MiniF2F.Test.amc12a_2021_p25`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( N : ℕ ) , ∀ ( _ : ( 0 < N ) ) , ∀ ( f : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( 0 < n ) ) , ( ( ( f n ) : ℝ ) = ( ( ( Finset.card ( Nat.divisors n ) ) / ( n ^ ( ( 1 : ℝ ) / 3 ) ) ) : ℝ ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n ≠ N ) ) , ∀ ( _ : ( 0 < n ) ) , ( ( f n ) < ( f N ) ) ) ) , ( ( List.sum ( Nat.digits 10 N ) ) = 9 )
```

### amc12b_2002_p2 · `MiniF2F.Test.amc12b_2002_p2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℤ ) , ∀ ( _ : @Eq ℤ x ( 4 ) ) , ( ( ( ( ( ( 3 * x ) - 2 ) * ( ( 4 * x ) + 1 ) ) - ( ( ( 3 * x ) - 2 ) * ( 4 * x ) ) ) + 1 ) = 11 )
```

### amc12b_2002_p4 · `MiniF2F.Test.amc12b_2002_p4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ∀ ( _ : ( ( Rat.den ( ( ( ( 1 / 2 ) + ( 1 / 3 ) ) + ( 1 / 7 ) ) + ( 1 / n ) ) ) = 1 ) ) , ( n = 42 )
```

### amc12b_2002_p7 · `MiniF2F.Test.amc12b_2002_p7`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℕ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ) ) , ∀ ( _ : ( b = ( a + 1 ) ) ) , ∀ ( _ : ( c = ( b + 1 ) ) ) , ∀ ( _ : ( ( ( a * b ) * c ) = ( 8 * ( ( a + b ) + c ) ) ) ) , ( ( ( a ^ 2 ) + ( ( b ^ 2 ) + ( c ^ 2 ) ) ) = 77 )
```

### amc12b_2002_p19 · `MiniF2F.Test.amc12b_2002_p19`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℝ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ) ) , ∀ ( _ : ( ( a * ( b + c ) ) = 152 ) ) , ∀ ( _ : ( ( b * ( c + a ) ) = 162 ) ) , ∀ ( _ : ( ( c * ( a + b ) ) = 170 ) ) , ( ( ( a * b ) * c ) = 720 )
```

### amc12b_2020_p2 · `MiniF2F.Test.amc12b_2020_p2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( ( ( 100 ^ 2 ) - ( 7 ^ 2 ) ) / ( ( 70 ^ 2 ) - ( 11 ^ 2 ) ) ) * ( ( ( 70 - 11 ) * ( 70 + 11 ) ) / ( ( 100 - 7 ) * ( 100 + 7 ) ) ) ) : ℝ ) = ( 1 : ℝ ) )
```

### amc12b_2020_p6 · `MiniF2F.Test.amc12b_2020_p6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : 9 ≤ n ) , ( ∃ x : ℕ , ( ( ( x ^ 2 ) : ℝ ) = ( ( ( ( Nat.factorial ( n + 2 ) ) - ( Nat.factorial ( n + 1 ) ) ) / ( Nat.factorial n ) ) : ℝ ) ) )
```

### amc12b_2020_p13 · `MiniF2F.Test.amc12b_2020_p13`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( Real.sqrt ( ( ( Real.log 6 ) / ( Real.log 2 ) ) + ( ( Real.log 6 ) / ( Real.log 3 ) ) ) ) = ( ( Real.sqrt ( ( Real.log 3 ) / ( Real.log 2 ) ) ) + ( Real.sqrt ( ( Real.log 2 ) / ( Real.log 3 ) ) ) ) )
```

### amc12b_2020_p21 · `MiniF2F.Test.amc12b_2020_p21`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( n ∈ S ) ↔ ( ( 0 < n ) ∧ ( ( ( ( n + 1000 ) / 70 ) : ℝ ) = ( ( Int.floor ( Real.sqrt n ) ) : ℝ ) ) ) ) ) ) , ( ( Finset.card S ) = 6 )
```

### amc12b_2020_p22 · `MiniF2F.Test.amc12b_2020_p22`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsGreatest { r : ℝ | ( ∃ t : ℝ , ( ( ( ( ( 2 ^ t ) - ( 3 * t ) ) * t ) / ( 4 ^ t ) ) = r ) ) } ( 1 / 12 ) )
```

### amc12b_2021_p1 · `MiniF2F.Test.amc12b_2021_p1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℤ ) ) , ∀ ( _ : ( ∀ x : ℤ , ( ( x ∈ S ) ↔ ( ( abs x ) < ( 3 * Real.pi ) ) ) ) ) , ( ( Finset.card S ) = 19 )
```

### amc12b_2021_p3 · `MiniF2F.Test.amc12b_2021_p3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( ( 2 + ( 1 / ( 1 + ( 1 / ( 2 + ( 2 / ( 3 + x ) ) ) ) ) ) ) = ( 144 / 53 ) ) ) , ( x = ( 3 / 4 ) )
```

### amc12b_2021_p4 · `MiniF2F.Test.amc12b_2021_p4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m a : ℕ ) , ∀ ( _ : ( ( m > 0 ) ∧ ( a > 0 ) ) ) , ∀ ( _ : ( ( ( m / a ) : ℝ ) = ( ( 3 / 4 ) : ℝ ) ) ) , ( ( ( ( ( 84 * m ) + ( 70 * a ) ) / ( m + a ) ) : ℝ ) = ( 76 : ℝ ) )
```

### amc12b_2021_p9 · `MiniF2F.Test.amc12b_2021_p9`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
let L := ( Real.log 2 ) ; ( ( ( ( ( Real.log 80 ) / L ) / ( L / ( Real.log 40 ) ) ) - ( ( ( Real.log 160 ) / L ) / ( L / ( Real.log 20 ) ) ) ) = 2 )
```

### amc12b_2021_p13 · `MiniF2F.Test.amc12b_2021_p13`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( x ∈ S ) ↔ ( ( 0 < x ) ∧ ( x ≤ ( 2 * Real.pi ) ) ∧ ( ( ( 1 - ( 3 * ( Real.sin x ) ) ) + ( 5 * ( Real.cos ( 3 * x ) ) ) ) = 0 ) ) ) ) ) , ( ( Finset.card S ) = 6 )
```

### amc12b_2021_p18 · `MiniF2F.Test.amc12b_2021_p18`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( z : ℂ ) , ∀ ( _ : ( ( 12 * ( Complex.normSq z ) ) = ( ( ( 2 * ( Complex.normSq ( z + 2 ) ) ) + ( Complex.normSq ( ( z ^ 2 ) + 1 ) ) ) + 31 ) ) ) , ( ( z + ( 6 / z ) ) = ( - 2 ) )
```

Grammar regression for TestAMC: 4377/4377 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## TestAlgebra1

SHA-256 of the checked page: `61ddae044c7380c05c13e2654cb98112df8e19fb1d5bbb6a60b9996e070cb144`
SHA-256 of the Lean files that declare its statements: `af4049faf664e001b9233f93944afd1ab32892592c2a5fa2d1969cc0859936ee`

### mathd_algebra_17 · `MiniF2F.Test.mathd_algebra_17`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℝ ) , ∀ ( _ : ( ( ( Real.sqrt ( 4 + ( Real.sqrt ( 16 + ( 16 * a ) ) ) ) ) + ( Real.sqrt ( 1 + ( Real.sqrt ( 1 + a ) ) ) ) ) = 6 ) ) , ( a = 8 )
```

### mathd_algebra_24 · `MiniF2F.Test.mathd_algebra_24`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( ( x / 50 ) = 40 ) ) , ( x = 2000 )
```

### mathd_algebra_33 · `MiniF2F.Test.mathd_algebra_33`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y z : ℝ ) , ∀ ( _ : ( x ≠ 0 ) ) , ∀ ( _ : ( ( 2 * x ) = ( 5 * y ) ) ) , ∀ ( _ : ( ( 7 * y ) = ( 10 * z ) ) ) , ( ( z / x ) = ( 7 / 25 ) )
```

### mathd_algebra_44 · `MiniF2F.Test.mathd_algebra_44`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( s t : ℝ ) , ∀ ( _ : ( s = ( 9 - ( 2 * t ) ) ) ) , ∀ ( _ : ( t = ( ( 3 * s ) + 1 ) ) ) , ( ( s = 1 ) ∧ ( t = 4 ) )
```

### mathd_algebra_76 · `MiniF2F.Test.mathd_algebra_76`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℤ → ℤ ) ) , ∀ ( _ : ( ∀ n : ℤ , ( ∀ ( _ : ( Odd n ) ) , ( ( f n ) = ( n ^ 2 ) ) ) ) ) , ∀ ( _ : ( ∀ n : ℤ , ( ∀ ( _ : ( Even n ) ) , ( ( f n ) = ( ( ( n ^ 2 ) - ( 4 * n ) ) - 1 ) ) ) ) ) , ( ( f 4 ) = ( - 1 ) )
```

### mathd_algebra_80 · `MiniF2F.Test.mathd_algebra_80`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( x ≠ ( - 1 ) ) ) , ∀ ( _ : ( ( ( x - 9 ) / ( x + 1 ) ) = 2 ) ) , ( x = ( - 11 ) )
```

### mathd_algebra_107 · `MiniF2F.Test.mathd_algebra_107`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( _ : ( ( ( ( ( x ^ 2 ) + ( 8 * x ) ) + ( y ^ 2 ) ) - ( 6 * y ) ) = 0 ) ) , ( ( ( ( x + 4 ) ^ 2 ) + ( ( y - 3 ) ^ 2 ) ) = ( 5 ^ 2 ) )
```

### mathd_algebra_113 · `MiniF2F.Test.mathd_algebra_113`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ( ( ( ( x ^ 2 ) - ( 14 * x ) ) + 3 ) ≥ ( ( ( 7 ^ 2 ) - ( 14 * 7 ) ) + 3 ) )
```

### mathd_algebra_114 · `MiniF2F.Test.mathd_algebra_114`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℝ ) , ∀ ( _ : @Eq ℝ a ( ( 8 : ℝ ) ) ) , ( ( ( ( 16 * ( ( a ^ 2 ) ^ ( ( 1 : ℝ ) / 3 ) ) ) ^ ( ( 1 : ℝ ) / 3 ) ) : ℝ ) = ( 4 : ℝ ) )
```

### mathd_algebra_125 · `MiniF2F.Test.mathd_algebra_125`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℕ ) , ∀ ( _ : ( ( x > 0 ) ∧ ( y > 0 ) ) ) , ∀ ( _ : ( ( 5 * x ) = y ) ) , ∀ ( _ : ( ( ( ( x - 3 ) + ( y - 3 ) ) : ℤ ) = ( 30 : ℤ ) ) ) , ( x = 6 )
```

### mathd_algebra_129 · `MiniF2F.Test.mathd_algebra_129`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℝ ) , ∀ ( _ : ( a ≠ 0 ) ) , ∀ ( _ : ( ( ( ( Inv.inv 8 ) / ( Inv.inv 4 ) ) - ( Inv.inv a ) ) = 1 ) ) , ( a = ( - 2 ) )
```

### mathd_algebra_137 · `MiniF2F.Test.mathd_algebra_137`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℕ ) , ∀ ( _ : ( ( ( x + ( ( 4 / 100 ) * x ) ) : ℝ ) = ( 598 : ℝ ) ) ) , ( x = 575 )
```

### mathd_algebra_139 · `MiniF2F.Test.mathd_algebra_139`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( s : ( ℝ → ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ∀ ( _ : ( x ≠ 0 ) ) , ( ∀ y : ℝ , ∀ ( _ : ( y ≠ 0 ) ) , ( ( s x y ) = ( ( ( 1 / y ) - ( 1 / x ) ) / ( x - y ) ) ) ) ) ) , ( ( s 3 11 ) = ( 1 / 33 ) )
```

### mathd_algebra_141 · `MiniF2F.Test.mathd_algebra_141`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( a * b ) = 180 ) ) , ∀ ( _ : ( ( 2 * ( a + b ) ) = 54 ) ) , ( ( ( a ^ 2 ) + ( b ^ 2 ) ) = 369 )
```

### mathd_algebra_142 · `MiniF2F.Test.mathd_algebra_142`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m b : ℝ ) , ∀ ( _ : ( ( ( m * 7 ) + b ) = ( - 1 ) ) ) , ∀ ( _ : ( ( ( m * ( - 1 ) ) + b ) = 7 ) ) , ( ( m + b ) = 5 )
```

### mathd_algebra_143 · `MiniF2F.Test.mathd_algebra_143`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f g : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( x + 1 ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( g x ) = ( ( x ^ 2 ) + 3 ) ) ) ) , ( ( f ( g 2 ) ) = 8 )
```

### mathd_algebra_148 · `MiniF2F.Test.mathd_algebra_148`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( c : ℝ ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( ( c * ( x ^ 3 ) ) - ( 9 * x ) ) + 3 ) ) ) ) , ∀ ( _ : ( ( f 2 ) = 9 ) ) , ( c = 3 )
```

### mathd_algebra_153 · `MiniF2F.Test.mathd_algebra_153`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℝ ) , ∀ ( _ : @Eq ℝ n ( ( 1 / 3 ) ) ) , ( ( ( ( ( Int.floor ( 10 * n ) ) + ( Int.floor ( 100 * n ) ) ) + ( Int.floor ( 1000 * n ) ) ) + ( Int.floor ( 10000 * n ) ) ) = 3702 )
```

### mathd_algebra_156 · `MiniF2F.Test.mathd_algebra_156`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( f g : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ t : ℝ , ( ( f t ) = ( t ^ 4 ) ) ) ) , ∀ ( _ : ( ∀ t : ℝ , ( ( g t ) = ( ( 5 * ( t ^ 2 ) ) - 6 ) ) ) ) , ∀ ( _ : ( ( f x ) = ( g x ) ) ) , ∀ ( _ : ( ( f y ) = ( g y ) ) ) , ∀ ( _ : ( ( x ^ 2 ) < ( y ^ 2 ) ) ) , ( ( ( y ^ 2 ) - ( x ^ 2 ) ) = 1 )
```

### mathd_algebra_158 · `MiniF2F.Test.mathd_algebra_158`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℕ ) , ∀ ( _ : ( Even a ) ) , ∀ ( _ : ( ( ( ( ∑ k ∈ ( Finset.range ( 7 + 1 ) ) , ( ( 2 * k ) + 1 ) ) - ( ∑ k ∈ ( Finset.range ( 4 + 1 ) ) , ( a + ( 2 * k ) ) ) ) : ℤ ) = ( 4 : ℤ ) ) ) , ( a = 8 )
```

### mathd_algebra_160 · `MiniF2F.Test.mathd_algebra_160`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n x : ℝ ) , ∀ ( _ : ( ( n + x ) = 97 ) ) , ∀ ( _ : ( ( n + ( 5 * x ) ) = 265 ) ) , ( ( n + ( 2 * x ) ) = 139 )
```

### mathd_algebra_171 · `MiniF2F.Test.mathd_algebra_171`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( 5 * x ) + 4 ) ) ) ) , ( ( f 1 ) = 9 )
```

### mathd_algebra_176 · `MiniF2F.Test.mathd_algebra_176`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ( ( ( ( x + 1 ) ^ 2 ) * x ) = ( ( ( x ^ 3 ) + ( 2 * ( x ^ 2 ) ) ) + x ) )
```

### mathd_algebra_184 · `MiniF2F.Test.mathd_algebra_184`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : NNReal ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ) ) , ∀ ( _ : ( ( a ^ 2 ) = ( 6 * b ) ) ) , ∀ ( _ : ( ( a ^ 2 ) = ( 54 / b ) ) ) , ( a = ( 3 * ( NNReal.sqrt 2 ) ) )
```

### mathd_algebra_188 · `MiniF2F.Test.mathd_algebra_188`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ ≃ ℝ ) ) , ∀ ( _ : ( ( f 2 ) = ( ( Equiv.symm f ) 2 ) ) ) , ( ( f ( f 2 ) ) = 2 )
```

### mathd_algebra_196 · `MiniF2F.Test.mathd_algebra_196`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( x ∈ S ) ↔ ( ( abs ( 2 - x ) ) = 3 ) ) ) ) , ( ( ∑ k ∈ S , k ) = 4 )
```

### mathd_algebra_208 · `MiniF2F.Test.mathd_algebra_208`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( Real.sqrt 1000000 ) - ( 1000000 ^ ( ( 1 : ℝ ) / 3 ) ) ) : ℝ ) = ( 900 : ℝ ) )
```

### mathd_algebra_209 · `MiniF2F.Test.mathd_algebra_209`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ ≃ ℝ ) ) , ∀ ( _ : ( ( ( Equiv.symm f ) 2 ) = 10 ) ) , ∀ ( _ : ( ( ( Equiv.symm f ) 10 ) = 1 ) ) , ∀ ( _ : ( ( ( Equiv.symm f ) 1 ) = 2 ) ) , ( ( f ( f 10 ) ) = 1 )
```

### mathd_algebra_215 · `MiniF2F.Test.mathd_algebra_215`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( x ∈ S ) ↔ ( ( ( x + 3 ) ^ 2 ) = 121 ) ) ) ) , ( ( ∑ k ∈ S , k ) = ( - 6 ) )
```

### mathd_algebra_246 · `MiniF2F.Test.mathd_algebra_246`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( ( ( a * ( x ^ 4 ) ) - ( b * ( x ^ 2 ) ) ) + x ) + 5 ) ) ) ) , ∀ ( _ : ( ( f ( - 3 ) ) = 2 ) ) , ( ( f 3 ) = 8 )
```

### mathd_algebra_263 · `MiniF2F.Test.mathd_algebra_263`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( y : ℝ ) , ∀ ( _ : ( 0 ≤ ( 19 + ( 3 * y ) ) ) ) , ∀ ( _ : ( ( Real.sqrt ( 19 + ( 3 * y ) ) ) = 7 ) ) , ( y = 10 )
```

### mathd_algebra_270 · `MiniF2F.Test.mathd_algebra_270`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ∀ ( _ : ( x ≠ ( - 2 ) ) ) , ( ( f x ) = ( 1 / ( x + 2 ) ) ) ) ) , ( ( f ( f 1 ) ) = ( 3 / 7 ) )
```

### mathd_algebra_275 · `MiniF2F.Test.mathd_algebra_275`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( ( ( ( 11 ^ ( ( 1 : ℝ ) / 4 ) ) ^ ( ( 3 * x ) - 3 ) ) : ℝ ) = ( ( 1 / 5 ) : ℝ ) ) ) , ( ( ( ( 11 ^ ( ( 1 : ℝ ) / 4 ) ) ^ ( ( 6 * x ) + 2 ) ) : ℝ ) = ( ( 121 / 25 ) : ℝ ) )
```

### mathd_algebra_276 · `MiniF2F.Test.mathd_algebra_276`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℤ ) , ∀ ( _ : ( ∀ x : ℝ , ( ( ( ( 10 * ( x ^ 2 ) ) - x ) - 24 ) = ( ( ( a * x ) - 8 ) * ( ( b * x ) + 3 ) ) ) ) ) , ( ( ( a * b ) + b ) = 12 )
```

Grammar regression for TestAlgebra1: 3374/3374 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## TestAlgebra2

SHA-256 of the checked page: `0180bd261ddd0309316b8227af2acaae131be9d850a8c953e20cce6abe39acfd`
SHA-256 of the Lean files that declare its statements: `af4049faf664e001b9233f93944afd1ab32892592c2a5fa2d1969cc0859936ee`

### mathd_algebra_288 · `MiniF2F.Test.mathd_algebra_288`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( n : NNReal ) , ∀ ( _ : ( ( x < 0 ) ∧ ( y < 0 ) ) ) , ∀ ( _ : ( ( abs y ) = 6 ) ) , ∀ ( _ : ( ( Real.sqrt ( ( ( x - 8 ) ^ 2 ) + ( ( y - 3 ) ^ 2 ) ) ) = 15 ) ) , ∀ ( _ : ( ( Real.sqrt ( ( x ^ 2 ) + ( y ^ 2 ) ) ) = ( Real.sqrt ( NNReal.toReal n ) ) ) ) , ( n = 52 )
```

### mathd_algebra_289 · `MiniF2F.Test.mathd_algebra_289`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k t m n : ℕ ) , ∀ ( _ : ( ( Nat.Prime m ) ∧ ( Nat.Prime n ) ) ) , ∀ ( _ : ( t < k ) ) , ∀ ( _ : ( ( ( ( ( k ^ 2 ) - ( m * k ) ) + n ) : ℤ ) = ( 0 : ℤ ) ) ) , ∀ ( _ : ( ( ( ( ( t ^ 2 ) - ( m * t ) ) + n ) : ℤ ) = ( 0 : ℤ ) ) ) , ( ( ( ( ( m ^ n ) + ( n ^ m ) ) + ( k ^ t ) ) + ( t ^ k ) ) = 20 )
```

### mathd_algebra_293 · `MiniF2F.Test.mathd_algebra_293`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : NNReal ) , let T := ( NNReal.toReal x ) ; ( ( ( ( Real.sqrt ( 60 * T ) ) * ( Real.sqrt ( 12 * T ) ) ) * ( Real.sqrt ( 63 * T ) ) ) = ( ( 36 * T ) * ( Real.sqrt ( 35 * T ) ) ) )
```

### mathd_algebra_296 · `MiniF2F.Test.mathd_algebra_296`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( abs ( ( ( ( 3491 : ℤ ) - 60 ) * ( 3491 + 60 ) ) - ( 3491 ^ 2 ) ) ) : ℤ ) = ( 3600 : ℤ ) )
```

### mathd_algebra_302 · `MiniF2F.Test.mathd_algebra_302`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( Complex.I / 2 ) ^ 2 ) = ( - ( 1 / 4 ) ) )
```

### mathd_algebra_304 · `MiniF2F.Test.mathd_algebra_304`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( 91 ^ 2 ) = 8281 )
```

### mathd_algebra_313 · `MiniF2F.Test.mathd_algebra_313`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( V I z : ℂ ) , ∀ ( _ : ( V = ( I * z ) ) ) , ∀ ( _ : ( V = ( 1 + Complex.I ) ) ) , ∀ ( _ : ( z = ( 2 - Complex.I ) ) ) , ( I = ( ( 1 / 5 ) + ( ( 3 / 5 ) * Complex.I ) ) )
```

### mathd_algebra_314 · `MiniF2F.Test.mathd_algebra_314`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : @Eq ℕ n ( 11 ) ) , ( ( ( ( ( 1 : ℚ ) / 4 ) ^ ( n + 1 ) ) * ( 2 ^ ( 2 * n ) ) ) = ( 1 / 4 ) )
```

### mathd_algebra_320 · `MiniF2F.Test.mathd_algebra_320`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : NNReal ) , ∀ ( a b c : ℕ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ) ) , ∀ ( _ : ( ( 2 * ( x ^ 2 ) ) = ( ( 4 * x ) + 9 ) ) ) , ∀ ( _ : ( x = ( ( a + ( NNReal.sqrt b ) ) / c ) ) ) , ∀ ( _ : ( ( ¬ ( ∃ n : ℕ , ( ( n > 1 ) ∧ ( ( n ∣ a ) ∧ ( ( ( n ^ 2 ) ∣ b ) ∧ ( n ∣ c ) ) ) ) ) ) ∧ ( ¬ ( IsSquare b ) ) ) ) , ( ( ( a + b ) + c ) = 26 )
```

### mathd_algebra_329 · `MiniF2F.Test.mathd_algebra_329`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( _ : ( ( 3 * y ) = x ) ) , ∀ ( _ : ( ( ( 2 * x ) + ( 5 * y ) ) = 11 ) ) , ( ( x + y ) = 4 )
```

### mathd_algebra_332 · `MiniF2F.Test.mathd_algebra_332`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( _ : ( ( ( x + y ) / 2 ) = 7 ) ) , ∀ ( _ : ( ( Real.sqrt ( x * y ) ) = ( Real.sqrt 19 ) ) ) , ( ( ( x ^ 2 ) + ( y ^ 2 ) ) = 158 )
```

### mathd_algebra_338 · `MiniF2F.Test.mathd_algebra_338`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℝ ) , ∀ ( _ : ( ( ( ( 3 * a ) + b ) + c ) = ( - 3 ) ) ) , ∀ ( _ : ( ( ( a + ( 3 * b ) ) + c ) = 9 ) ) , ∀ ( _ : ( ( ( a + b ) + ( 3 * c ) ) = 19 ) ) , ( ( ( a * b ) * c ) = ( - 56 ) )
```

### mathd_algebra_342 · `MiniF2F.Test.mathd_algebra_342`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a d : ℝ ) , ∀ ( _ : ( ( ∑ k ∈ ( Finset.range ( 4 + 1 ) ) , ( a + ( k * d ) ) ) = 70 ) ) , ∀ ( _ : ( ( ∑ k ∈ ( Finset.range ( 9 + 1 ) ) , ( a + ( k * d ) ) ) = 210 ) ) , ( a = ( 42 / 5 ) )
```

### mathd_algebra_346 · `MiniF2F.Test.mathd_algebra_346`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f g : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( 2 * x ) - 3 ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( g x ) = ( x + 1 ) ) ) ) , ( ( g ( ( f 5 ) - 1 ) ) = 7 )
```

### mathd_algebra_354 · `MiniF2F.Test.mathd_algebra_354`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a d : ℝ ) , ∀ ( _ : ( ( a + ( 6 * d ) ) = 30 ) ) , ∀ ( _ : ( ( a + ( 10 * d ) ) = 60 ) ) , ( ( a + ( 20 * d ) ) = 135 )
```

### mathd_algebra_359 · `MiniF2F.Test.mathd_algebra_359`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( y : ℝ ) , ∀ ( _ : ( ( ( y + 6 ) + y ) = ( 2 * 12 ) ) ) , ( y = 9 )
```

### mathd_algebra_362 · `MiniF2F.Test.mathd_algebra_362`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( ( a ^ 2 ) * ( b ^ 3 ) ) = ( 32 / 27 ) ) ) , ∀ ( _ : ( ( a / ( b ^ 3 ) ) = ( 27 / 4 ) ) ) , ( ( a + b ) = ( 8 / 3 ) )
```

### mathd_algebra_388 · `MiniF2F.Test.mathd_algebra_388`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y z : ℝ ) , ∀ ( _ : ( ( ( ( 3 * x ) + ( 4 * y ) ) - ( 12 * z ) ) = 10 ) ) , ∀ ( _ : ( ( ( ( ( - 2 ) * x ) - ( 3 * y ) ) + ( 9 * z ) ) = ( - 4 ) ) ) , ( x = 14 )
```

### mathd_algebra_398 · `MiniF2F.Test.mathd_algebra_398`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℝ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ) ) , ∀ ( _ : ( ( 9 * b ) = ( 20 * c ) ) ) , ∀ ( _ : ( ( 7 * a ) = ( 4 * b ) ) ) , ( ( 63 * a ) = ( 80 * c ) )
```

### mathd_algebra_400 · `MiniF2F.Test.mathd_algebra_400`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( ( 5 + ( ( 500 / 100 ) * 10 ) ) = ( ( 110 / 100 ) * x ) ) ) , ( x = 50 )
```

### mathd_algebra_412 · `MiniF2F.Test.mathd_algebra_412`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( _ : ( ( x + y ) = 25 ) ) , ∀ ( _ : ( ( x - y ) = 11 ) ) , ( x = 18 )
```

### mathd_algebra_419 · `MiniF2F.Test.mathd_algebra_419`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( a = ( - 1 ) ) ) , ∀ ( _ : ( b = 5 ) ) , ( ( ( ( - a ) - ( b ^ 2 ) ) + ( 3 * ( a * b ) ) ) = ( - 39 ) )
```

### mathd_algebra_427 · `MiniF2F.Test.mathd_algebra_427`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y z : ℝ ) , ∀ ( _ : ( ( ( 3 * x ) + y ) = 17 ) ) , ∀ ( _ : ( ( ( 5 * y ) + z ) = 14 ) ) , ∀ ( _ : ( ( ( 3 * x ) + ( 5 * z ) ) = 41 ) ) , ( ( ( x + y ) + z ) = 12 )
```

### mathd_algebra_432 · `MiniF2F.Test.mathd_algebra_432`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ( ( ( x + 3 ) * ( ( 2 * x ) - 6 ) ) = ( ( 2 * ( x ^ 2 ) ) - 18 ) )
```

### mathd_algebra_440 · `MiniF2F.Test.mathd_algebra_440`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( ( ( 3 / 2 ) / 3 ) = ( x / 10 ) ) ) , ( x = 5 )
```

### mathd_algebra_441 · `MiniF2F.Test.mathd_algebra_441`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( x ≠ 0 ) ) , ( ( ( ( 12 / ( x * x ) ) * ( ( x ^ 4 ) / ( 14 * x ) ) ) * ( 35 / ( 3 * x ) ) ) = 10 )
```

### mathd_algebra_452 · `MiniF2F.Test.mathd_algebra_452`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( ( a ( n + 2 ) ) - ( a ( n + 1 ) ) ) = ( ( a ( n + 1 ) ) - ( a n ) ) ) ) ) , ∀ ( _ : ( ( a 1 ) = ( 2 / 3 ) ) ) , ∀ ( _ : ( ( a 9 ) = ( 4 / 5 ) ) ) , ( ( a 5 ) = ( 11 / 15 ) )
```

### mathd_algebra_459 · `MiniF2F.Test.mathd_algebra_459`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c d : ℚ ) , ∀ ( _ : ( ( 3 * a ) = ( ( b + c ) + d ) ) ) , ∀ ( _ : ( ( 4 * b ) = ( ( a + c ) + d ) ) ) , ∀ ( _ : ( ( 2 * c ) = ( ( a + b ) + d ) ) ) , ∀ ( _ : ( ( ( ( 8 * a ) + ( 10 * b ) ) + ( 6 * c ) ) = 24 ) ) , ( ( ( Rat.den d ) + ( Rat.num d ) ) = 28 )
```

### mathd_algebra_478 · `MiniF2F.Test.mathd_algebra_478`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( b h V : ℝ ) , ∀ ( _ : ( ( b > 0 ) ∧ ( h > 0 ) ∧ ( V > 0 ) ) ) , ∀ ( _ : ( V = ( ( 1 / 3 ) * ( b * h ) ) ) ) , ∀ ( _ : ( b = 30 ) ) , ∀ ( _ : ( h = ( 13 / 2 ) ) ) , ( V = 65 )
```

### mathd_algebra_484 · `MiniF2F.Test.mathd_algebra_484`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( Real.log 27 ) / ( Real.log 3 ) ) = 3 )
```

### mathd_algebra_487 · `MiniF2F.Test.mathd_algebra_487`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c d : ℝ ) , ∀ ( _ : ( b = ( a ^ 2 ) ) ) , ∀ ( _ : ( ( a + b ) = 1 ) ) , ∀ ( _ : ( d = ( c ^ 2 ) ) ) , ∀ ( _ : ( ( c + d ) = 1 ) ) , ∀ ( _ : ( a ≠ c ) ) , ( ( Real.sqrt ( ( ( a - c ) ^ 2 ) + ( ( b - d ) ^ 2 ) ) ) = ( Real.sqrt 10 ) )
```

### mathd_algebra_513 · `MiniF2F.Test.mathd_algebra_513`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( ( 3 * a ) + ( 2 * b ) ) = 5 ) ) , ∀ ( _ : ( ( a + b ) = 2 ) ) , ( ( a = 1 ) ∧ ( b = 1 ) )
```

### mathd_algebra_598 · `MiniF2F.Test.mathd_algebra_598`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c d : ℝ ) , ∀ ( _ : ( ( ( 4 ^ a ) : ℝ ) = ( 5 : ℝ ) ) ) , ∀ ( _ : ( ( ( 5 ^ b ) : ℝ ) = ( 6 : ℝ ) ) ) , ∀ ( _ : ( ( ( 6 ^ c ) : ℝ ) = ( 7 : ℝ ) ) ) , ∀ ( _ : ( ( ( 7 ^ d ) : ℝ ) = ( 8 : ℝ ) ) ) , ( ( ( ( ( a * b ) * c ) * d ) : ℝ ) = ( ( 3 / 2 ) : ℝ ) )
```

### mathd_algebra_756 · `MiniF2F.Test.mathd_algebra_756`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( ( 2 ^ a ) : ℝ ) = ( 32 : ℝ ) ) ) , ∀ ( _ : ( ( ( a ^ b ) : ℝ ) = ( 125 : ℝ ) ) ) , ( ( ( b ^ a ) : ℝ ) = ( 243 : ℝ ) )
```

Grammar regression for TestAlgebra2: 3381/3381 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## TestNumberTheory1

SHA-256 of the checked page: `1bde3089bd8d8a883468600787cd70b7accf4bc959e2571fe7c45aacee23c227`
SHA-256 of the Lean files that declare its statements: `af4049faf664e001b9233f93944afd1ab32892592c2a5fa2d1969cc0859936ee`

### mathd_numbertheory_3 · `MiniF2F.Test.mathd_numbertheory_3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ∑ x ∈ ( Finset.range ( 9 + 1 ) ) , ( ( x + 1 ) ^ 2 ) ) % 10 ) = 5 )
```

### mathd_numbertheory_5 · `MiniF2F.Test.mathd_numbertheory_5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : 10 ≤ n ) , ∀ ( _ : ( ∃ x : ℕ , ( ( x ^ 2 ) = n ) ) ) , ∀ ( _ : ( ∃ t : ℕ , ( ( t ^ 3 ) = n ) ) ) , ( 64 ≤ n )
```

### mathd_numbertheory_12 · `MiniF2F.Test.mathd_numbertheory_12`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( Finset.card ( Finset.filter ( fun x => ( 20 ∣ x ) ) ( Finset.Icc 15 85 ) ) ) = 4 )
```

### mathd_numbertheory_34 · `MiniF2F.Test.mathd_numbertheory_34`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℕ ) , ∀ ( _ : ( x < 100 ) ) , ∀ ( _ : ( ( ( x * 9 ) % 100 ) = 1 ) ) , ( x = 89 )
```

### mathd_numbertheory_66 · `MiniF2F.Test.mathd_numbertheory_66`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( 194 % 11 ) = 7 )
```

### mathd_numbertheory_85 · `MiniF2F.Test.mathd_numbertheory_85`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( ( 1 * ( 3 ^ 3 ) ) + ( 2 * ( 3 ^ 2 ) ) ) + ( 2 * 3 ) ) + 2 ) = 53 )
```

### mathd_numbertheory_99 · `MiniF2F.Test.mathd_numbertheory_99`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( ( ( 2 * n ) % 47 ) = 15 ) ) , ( ( n % 47 ) = 31 )
```

### mathd_numbertheory_100 · `MiniF2F.Test.mathd_numbertheory_100`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ∀ ( _ : ( ( Nat.gcd n 40 ) = 10 ) ) , ∀ ( _ : ( ( Nat.lcm n 40 ) = 280 ) ) , ( n = 70 )
```

### mathd_numbertheory_127 · `MiniF2F.Test.mathd_numbertheory_127`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ∑ k ∈ ( Finset.range ( 100 + 1 ) ) , ( 2 ^ k ) ) % 7 ) = 3 )
```

### mathd_numbertheory_135 · `MiniF2F.Test.mathd_numbertheory_135`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n A B C : ℕ ) , ∀ ( _ : ( n = ( ( 3 ^ 17 ) + ( 3 ^ 10 ) ) ) ) , ∀ ( _ : ( 11 ∣ ( n + 1 ) ) ) , ∀ ( _ : ( List.Pairwise ( fun x => ( fun x_1 => ( x ≠ x_1 ) ) ) [ A , B , C ] ) ) , ∀ ( _ : ( { A , B , C } < ( Finset.Icc 0 9 ) ) ) , ∀ ( _ : ( ( Odd A ) ∧ ( Odd C ) ) ) , ∀ ( _ : ( ¬ ( ( 3 ∣ B ) ) ) ) , ∀ ( _ : ( ( Nat.digits 10 n ) = [ B , A , B , C , C , A , C , B , A ] ) ) , ( ( ( ( 100 * A ) + ( 10 * B ) ) + C ) = 129 )
```

### mathd_numbertheory_150 · `MiniF2F.Test.mathd_numbertheory_150`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { n : ℕ | ( ¬ ( Nat.Prime ( 7 + ( 30 * n ) ) ) ) } 6 )
```

### mathd_numbertheory_175 · `MiniF2F.Test.mathd_numbertheory_175`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( 2 ^ 2010 ) % 10 ) = 4 )
```

### mathd_numbertheory_185 · `MiniF2F.Test.mathd_numbertheory_185`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( ( n % 5 ) = 3 ) ) , ( ( ( 2 * n ) % 5 ) = 1 )
```

### mathd_numbertheory_207 · `MiniF2F.Test.mathd_numbertheory_207`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( 8 * ( 9 ^ 2 ) ) + ( 5 * 9 ) ) + 2 ) = 695 )
```

### mathd_numbertheory_212 · `MiniF2F.Test.mathd_numbertheory_212`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( ( 16 ^ 17 ) * ( 17 ^ 18 ) ) * ( 18 ^ 19 ) ) % 10 ) = 8 )
```

### mathd_numbertheory_222 · `MiniF2F.Test.mathd_numbertheory_222`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( b : ℕ ) , ∀ ( _ : ( ( Nat.lcm 120 b ) = 3720 ) ) , ∀ ( _ : ( ( Nat.gcd 120 b ) = 8 ) ) , ( b = 248 )
```

### mathd_numbertheory_227 · `MiniF2F.Test.mathd_numbertheory_227`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y n : PNat ) , ∀ ( _ : ( ( ( ( ( PNat.val x ) / 4 ) + ( ( PNat.val y ) / 6 ) ) : ℝ ) = ( ( ( ( PNat.val x ) + ( PNat.val y ) ) / ( PNat.val n ) ) : ℝ ) ) ) , ( n = 5 )
```

### mathd_numbertheory_229 · `MiniF2F.Test.mathd_numbertheory_229`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( 5 ^ 30 ) % 7 ) = 1 )
```

### mathd_numbertheory_233 · `MiniF2F.Test.mathd_numbertheory_233`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( b : ( ZMod ( 11 ^ 2 ) ) ) , ∀ ( _ : @Eq ( ZMod ( 11 ^ 2 ) ) b ( ( Inv.inv 24 ) ) ) , ( b = 116 )
```

### mathd_numbertheory_234 · `MiniF2F.Test.mathd_numbertheory_234`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℕ ) , ∀ ( _ : ( ( 1 ≤ a ) ∧ ( a ≤ 9 ) ∧ ( b ≤ 9 ) ) ) , ∀ ( _ : ( ( ( ( 10 * a ) + b ) ^ 3 ) = 912673 ) ) , ( ( a + b ) = 16 )
```

### mathd_numbertheory_235 · `MiniF2F.Test.mathd_numbertheory_235`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( 29 * 79 ) + ( 31 * 81 ) ) % 10 ) = 2 )
```

### mathd_numbertheory_237 · `MiniF2F.Test.mathd_numbertheory_237`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ∑ k ∈ ( Finset.range ( 100 + 1 ) ) , k ) % 6 ) = 4 )
```

### mathd_numbertheory_239 · `MiniF2F.Test.mathd_numbertheory_239`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) 12 , k ) % 4 ) = 2 )
```

### mathd_numbertheory_247 · `MiniF2F.Test.mathd_numbertheory_247`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( ( ( 3 * n ) % 2 ) = 11 ) ) , ( ( n % 11 ) = 8 )
```

### mathd_numbertheory_254 · `MiniF2F.Test.mathd_numbertheory_254`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( 239 + 174 ) + 83 ) % 10 ) = 6 )
```

### mathd_numbertheory_277 · `MiniF2F.Test.mathd_numbertheory_277`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { x : ℕ | ( ∃ m n : ℕ , ∃ ( _ : ( ( Nat.gcd m n ) = 6 ) ) , ∃ ( _ : ( ( Nat.lcm m n ) = 126 ) ) , ( ( m + n ) = x ) ) } 60 )
```

### mathd_numbertheory_293 · `MiniF2F.Test.mathd_numbertheory_293`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≤ 9 ) ) , ∀ ( _ : ( 11 ∣ ( ( ( 20 * 100 ) + ( 10 * n ) ) + 7 ) ) ) , ( n = 5 )
```

### mathd_numbertheory_296 · `MiniF2F.Test.mathd_numbertheory_296`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { n : ℕ | ( ( 2 ≤ n ) ∧ ( ∃ x : ℕ , ( ( ( x ^ 3 ) = n ) ∧ ( ∃ t : ℕ , ( ( t ^ 4 ) = n ) ) ) ) ) } 4096 )
```

### mathd_numbertheory_299 · `MiniF2F.Test.mathd_numbertheory_299`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( ( ( ( ( 1 * 3 ) * 5 ) * 7 ) * 9 ) * 11 ) * 13 ) % 10 ) = 5 )
```

### mathd_numbertheory_314 · `MiniF2F.Test.mathd_numbertheory_314`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( r : ℕ ) , ∀ ( _ : ( r = ( 1342 % 13 ) ) ) , ( IsLeast { n : ℕ | ( ( 0 < n ) ∧ ( ( 1342 ∣ n ) ∧ ( ( n % 13 ) < r ) ) ) } 6710 )
```

Grammar regression for TestNumberTheory1: 2984/2984 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## TestNumberTheory2

SHA-256 of the checked page: `4cac48e62cda150d3b1bc1cec998a219bd68032f015cfb3f0b24fb3f55bf9534`
SHA-256 of the Lean files that declare its statements: `af4049faf664e001b9233f93944afd1ab32892592c2a5fa2d1969cc0859936ee`

### mathd_numbertheory_320 · `MiniF2F.Test.mathd_numbertheory_320`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n < 101 ) ) , ∀ ( _ : ( 101 ∣ ( IRStatement.natSub 123456 n ) ) ) , ( n = 34 )
```

### mathd_numbertheory_321 · `MiniF2F.Test.mathd_numbertheory_321`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ( ZMod 1399 ) ) , ∀ ( _ : @Eq ( ZMod 1399 ) n ( ( Inv.inv 160 ) ) ) , ( n = 1058 )
```

### mathd_numbertheory_328 · `MiniF2F.Test.mathd_numbertheory_328`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( 5 ^ 999999 ) % 7 ) = 6 )
```

### mathd_numbertheory_341 · `MiniF2F.Test.mathd_numbertheory_341`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A B C : ℕ ) , ∀ ( _ : ( ( A ≤ 9 ) ∧ ( B ≤ 9 ) ∧ ( C ≤ 9 ) ) ) , ∀ ( _ : ( ( Nat.digits 10 ( ( 5 ^ 100 ) % 1000 ) ) = [ C , B , A ] ) ) , ( ( ( A + B ) + C ) = 13 )
```

### mathd_numbertheory_342 · `MiniF2F.Test.mathd_numbertheory_342`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( 54 % 6 ) = 0 )
```

### mathd_numbertheory_343 · `MiniF2F.Test.mathd_numbertheory_343`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ∏ k ∈ ( Finset.range ( 5 + 1 ) ) , ( ( 2 * k ) + 1 ) ) % 10 ) = 5 )
```

### mathd_numbertheory_345 · `MiniF2F.Test.mathd_numbertheory_345`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( ( ( ( ( 2000 + 2001 ) + 2002 ) + 2003 ) + 2004 ) + 2005 ) + 2006 ) % 7 ) = 0 )
```

### mathd_numbertheory_353 · `MiniF2F.Test.mathd_numbertheory_353`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ℕ ) , ∀ ( _ : @Eq ℕ S ( ( ∑ k ∈ Finset.Icc ( 2010 : ℕ ) 4018 , k ) ) ) , ( ( S % 2009 ) = 0 )
```

### mathd_numbertheory_427 · `MiniF2F.Test.mathd_numbertheory_427`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A : ℕ ) , ∀ ( _ : @Eq ℕ A ( ( ∑ k ∈ ( Nat.divisors 500 ) , k ) ) ) , ( ( ∑ k ∈ ( Finset.filter ( fun x => ( Nat.Prime x ) ) ( Nat.divisors A ) ) , k ) = 25 )
```

### mathd_numbertheory_430 · `MiniF2F.Test.mathd_numbertheory_430`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A B C : ℕ ) , ∀ ( _ : ( ( 1 ≤ A ) ∧ ( A ≤ 9 ) ) ) , ∀ ( _ : ( ( 1 ≤ B ) ∧ ( B ≤ 9 ) ) ) , ∀ ( _ : ( ( 1 ≤ C ) ∧ ( C ≤ 9 ) ) ) , ∀ ( _ : ( A ≠ B ) ) , ∀ ( _ : ( A ≠ C ) ) , ∀ ( _ : ( B ≠ C ) ) , ∀ ( _ : ( ( A + B ) = C ) ) , ∀ ( _ : ( ( IRStatement.natSub ( ( 10 * A ) + A ) B ) = ( 2 * C ) ) ) , ∀ ( _ : ( ( C * B ) = ( ( ( 10 * A ) + A ) + A ) ) ) , ( ( ( A + B ) + C ) = 8 )
```

### mathd_numbertheory_435 · `MiniF2F.Test.mathd_numbertheory_435`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k : ℕ ) , ∀ ( _ : ( 0 < k ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( GCDMonoid.gcd ( ( 6 * n ) + k ) ( ( 6 * n ) + 3 ) ) = 1 ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( GCDMonoid.gcd ( ( 6 * n ) + k ) ( ( 6 * n ) + 2 ) ) = 1 ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( GCDMonoid.gcd ( ( 6 * n ) + k ) ( ( 6 * n ) + 1 ) ) = 1 ) ) ) , ( 5 ≤ k )
```

### mathd_numbertheory_447 · `MiniF2F.Test.mathd_numbertheory_447`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∑ k ∈ ( Finset.filter ( fun x => ( 3 ∣ x ) ) ( Finset.Icc 1 49 ) ) , ( k % 10 ) ) = 78 )
```

### mathd_numbertheory_451 · `MiniF2F.Test.mathd_numbertheory_451`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( n ∈ S ) ↔ ( ( 2010 ≤ n ) ∧ ( n ≤ 2019 ) ∧ ( ∃ m : ℕ , ( ( ( Finset.card ( Nat.divisors m ) ) = 4 ) ∧ ( ( ∑ p ∈ ( Nat.divisors m ) , p ) = n ) ) ) ) ) ) ) , ( ( ∑ k ∈ S , k ) = 2016 )
```

### mathd_numbertheory_457 · `MiniF2F.Test.mathd_numbertheory_457`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { n : ℕ | ( ( 0 < n ) ∧ ( 80325 ∣ ( Nat.factorial n ) ) ) } 17 )
```

### mathd_numbertheory_483 · `MiniF2F.Test.mathd_numbertheory_483`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A : ( ℕ → ℕ ) ) , ∀ ( _ : ( ( A 1 ) = 1 ) ) , ∀ ( _ : ( ( A 2 ) = 1 ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( A ( n + 2 ) ) = ( ( A ( n + 1 ) ) + ( A n ) ) ) ) ) , ( ( ( A 100 ) % 4 ) = 3 )
```

### mathd_numbertheory_495 · `MiniF2F.Test.mathd_numbertheory_495`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { x : ℕ | ( ∃ A B : ℕ , ∃ ( _ : ( ( A > 0 ) ∧ ( B > 0 ) ) ) , ∃ ( _ : ( ( A % 10 ) = 2 ) ) , ∃ ( _ : ( ( B % 10 ) = 4 ) ) , ∃ ( _ : ( ( Nat.gcd A B ) = 6 ) ) , ( ( Nat.lcm A B ) = x ) ) } 108 )
```

### mathd_numbertheory_517 · `MiniF2F.Test.mathd_numbertheory_517`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( 121 * 122 ) * 123 ) % 4 ) = 2 )
```

### mathd_numbertheory_521 · `MiniF2F.Test.mathd_numbertheory_521`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m n : ℕ ) , ∀ ( _ : ( Even m ) ) , ∀ ( _ : ( Even n ) ) , ∀ ( _ : ( ( IRStatement.natSub m n ) = 2 ) ) , ∀ ( _ : ( ( m * n ) = 288 ) ) , ( m = 18 )
```

### mathd_numbertheory_541 · `MiniF2F.Test.mathd_numbertheory_541`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m n : ℕ ) , ∀ ( _ : ( 1 < m ) ) , ∀ ( _ : ( 1 < n ) ) , ∀ ( _ : ( ( m * n ) = 2005 ) ) , ( ( m + n ) = 406 )
```

### mathd_numbertheory_551 · `MiniF2F.Test.mathd_numbertheory_551`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( 1529 % 6 ) = 5 )
```

### mathd_numbertheory_552 · `MiniF2F.Test.mathd_numbertheory_552`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f g h : ( PNat → ℕ ) ) , ∀ ( _ : ( ∀ x : PNat , ( ( f x ) = ( ( 12 * ( PNat.val x ) ) + 7 ) ) ) ) , ∀ ( _ : ( ∀ x : PNat , ( ( g x ) = ( ( 5 * ( PNat.val x ) ) + 2 ) ) ) ) , ∀ ( _ : ( ∀ x : PNat , ( ( h x ) = ( Nat.gcd ( f x ) ( g x ) ) ) ) ) , ∀ ( h₃ : ( Fintype ( ↥ ( Set.range h ) ) ) ) , ( ( ∑ k ∈ ( Set.toFinset ( Set.range h ) ) , k ) = 12 )
```

### mathd_numbertheory_559 · `MiniF2F.Test.mathd_numbertheory_559`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { x : ℕ | ( ( 0 < x ) ∧ ( ( ( x % 3 ) = 2 ) ∧ ( ∃ y : ℕ , ( ( ( y % 5 ) = 4 ) ∧ ( ( x % 10 ) = ( y % 10 ) ) ) ) ) ) } 14 )
```

### mathd_numbertheory_582 · `MiniF2F.Test.mathd_numbertheory_582`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ∀ ( _ : ( 3 ∣ n ) ) , ( ( ( ( ( n + 4 ) + ( n + 6 ) ) + ( n + 8 ) ) % 9 ) = 0 )
```

### mathd_numbertheory_618 · `MiniF2F.Test.mathd_numbertheory_618`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( p : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ x : ℕ , ( ( p x ) = ( ( IRStatement.natSub ( x ^ 2 ) x ) + 41 ) ) ) ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( _ : ( 1 < ( Nat.gcd ( p n ) ( p ( n + 1 ) ) ) ) ) , ( 41 ≤ n )
```

### mathd_numbertheory_711 · `MiniF2F.Test.mathd_numbertheory_711`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { x : ℕ | ( ∃ m n : ℕ , ∃ ( _ : ( ( m > 0 ) ∧ ( n > 0 ) ) ) , ∃ ( _ : ( ( GCDMonoid.gcd m n ) = 8 ) ) , ∃ ( _ : ( ( GCDMonoid.lcm m n ) = 112 ) ) , ( ( m + n ) = x ) ) } 72 )
```

### mathd_numbertheory_728 · `MiniF2F.Test.mathd_numbertheory_728`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( IRStatement.natSub ( 29 ^ 13 ) ( 5 ^ 13 ) ) % 7 ) = 3 )
```

### mathd_numbertheory_764 · `MiniF2F.Test.mathd_numbertheory_764`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ℕ ) , ∀ ( _ : ( Nat.Prime p ) ) , ∀ ( _ : ( 7 ≤ p ) ) , ( ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) ( IRStatement.natSub p 2 ) , ( ( Inv.inv ( k : ( ZMod p ) ) ) * ( Inv.inv ( ( k : ( ZMod p ) ) + 1 ) ) ) ) = 2 )
```

### mathd_numbertheory_765 · `MiniF2F.Test.mathd_numbertheory_765`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsGreatest { x : ℤ | ( ( x < 0 ) ∧ ( ( ( 24 * x ) % 1199 ) = 15 ) ) } ( - 449 ) )
```

### mathd_numbertheory_769 · `MiniF2F.Test.mathd_numbertheory_769`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( 129 ^ 34 ) + ( 96 ^ 38 ) ) % 11 ) = 9 )
```

### mathd_numbertheory_1124 · `MiniF2F.Test.mathd_numbertheory_1124`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≤ 9 ) ) , ∀ ( _ : ( 18 ∣ ( ( 374 * 10 ) + n ) ) ) , ( n = 4 )
```

Grammar regression for TestNumberTheory2: 2984/2984 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## TestCustom

SHA-256 of the checked page: `be68429721988432b61243c41067d6edd8b8490472e3a5f7b7d3f4b65fc63c0b`
SHA-256 of the Lean files that declare its statements: `af4049faf664e001b9233f93944afd1ab32892592c2a5fa2d1969cc0859936ee`

### algebra_2varlineareq_fp3zeq11_3tfm1m5zeqn68_feqn10_zeq7 · `MiniF2F.Test.algebra_2varlineareq_fp3zeq11_3tfm1m5zeqn68_feqn10_zeq7`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f z : ℂ ) , ∀ ( _ : ( ( f + ( 3 * z ) ) = 11 ) ) , ∀ ( _ : ( ( ( 3 * ( f - 1 ) ) - ( 5 * z ) ) = ( - 68 ) ) ) , ( ( f = ( - 10 ) ) ∧ ( z = 7 ) )
```

### algebra_9onxpypzleqsum2onxpy · `MiniF2F.Test.algebra_9onxpypzleqsum2onxpy`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y z : ℝ ) , ∀ ( _ : ( ( x > 0 ) ∧ ( y > 0 ) ∧ ( z > 0 ) ) ) , ( ( 9 / ( ( x + y ) + z ) ) ≤ ( ( ( 2 / ( x + y ) ) + ( 2 / ( y + z ) ) ) + ( 2 / ( z + x ) ) ) )
```

### algebra_abpbcpcageq3_sumaonsqrtapbgeq3onsqrt2 · `MiniF2F.Test.algebra_abpbcpcageq3_sumaonsqrtapbgeq3onsqrt2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℝ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ) ) , ∀ ( _ : ( 3 ≤ ( ( ( a * b ) + ( b * c ) ) + ( c * a ) ) ) ) , ( ( 3 / ( Real.sqrt 2 ) ) ≤ ( ( ( a / ( Real.sqrt ( a + b ) ) ) + ( b / ( Real.sqrt ( b + c ) ) ) ) + ( c / ( Real.sqrt ( c + a ) ) ) ) )
```

### algebra_absapbon1pabsapbleqsumabsaon1pabsa · `MiniF2F.Test.algebra_absapbon1pabsapbleqsumabsaon1pabsa`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ( ( ( abs ( a + b ) ) / ( 1 + ( abs ( a + b ) ) ) ) ≤ ( ( ( abs a ) / ( 1 + ( abs a ) ) ) + ( ( abs b ) / ( 1 + ( abs b ) ) ) ) )
```

### algebra_absxm1pabsxpabsxp1eqxp2_0leqxleq1 · `MiniF2F.Test.algebra_absxm1pabsxpabsxp1eqxp2_0leqxleq1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( ( ( ( abs ( x - 1 ) ) + ( abs x ) ) + ( abs ( x + 1 ) ) ) = ( x + 2 ) ) ) , ( ( 0 ≤ x ) ∧ ( x ≤ 1 ) )
```

### algebra_amgm_sum1toneqn_prod1tonleq1 · `MiniF2F.Test.algebra_amgm_sum1toneqn_prod1tonleq1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → NNReal ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( ( ∑ x ∈ ( Finset.range n ) , ( a x ) ) = n ) ) , ( ( ∏ x ∈ ( Finset.range n ) , ( a x ) ) ≤ 1 )
```

### algebra_amgm_sumasqdivbgeqsuma · `MiniF2F.Test.algebra_amgm_sumasqdivbgeqsuma`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c d : ℝ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ∧ ( d > 0 ) ) ) , ( ( ( ( ( ( a ^ 2 ) / b ) + ( ( b ^ 2 ) / c ) ) + ( ( c ^ 2 ) / d ) ) + ( ( d ^ 2 ) / a ) ) ≥ ( ( ( a + b ) + c ) + d ) )
```

### algebra_apbmpcneq0_aeq0anbeq0anceq0 · `MiniF2F.Test.algebra_apbmpcneq0_aeq0anbeq0anceq0`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℚ ) , ∀ ( m n : ℝ ) , ∀ ( _ : ( ( m > 0 ) ∧ ( n > 0 ) ) ) , ∀ ( _ : ( ( m ^ 3 ) = 2 ) ) , ∀ ( _ : ( ( n ^ 3 ) = 4 ) ) , ∀ ( _ : ( ( ( ( Rat.cast a ) + ( ( Rat.cast b ) * m ) ) + ( ( Rat.cast c ) * n ) ) = 0 ) ) , ( ( ( a = 0 ) ) ∧ ( ( b = 0 ) ) ∧ ( ( c = 0 ) ) )
```

### algebra_apbon2pownleqapownpbpowon2 · `MiniF2F.Test.algebra_apbon2pownleqapownpbpowon2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( n : ℕ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ) ) , ∀ ( _ : ( 0 < n ) ) , ( ( ( ( a + b ) / 2 ) ^ n ) ≤ ( ( ( a ^ n ) + ( b ^ n ) ) / 2 ) )
```

### algebra_apbpceq2_abpbcpcaeq1_aleq1on3anbleq1ancleq4on3 · `MiniF2F.Test.algebra_apbpceq2_abpbcpcaeq1_aleq1on3anbleq1ancleq4on3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℝ ) , ∀ ( _ : ( ( a ≤ b ) ∧ ( b ≤ c ) ) ) , ∀ ( _ : ( ( ( a + b ) + c ) = 2 ) ) , ∀ ( _ : ( ( ( ( a * b ) + ( b * c ) ) + ( c * a ) ) = 1 ) ) , ( ( 0 ≤ a ) ) ∧ ( ( ( a ≤ ( 1 / 3 ) ) ) ∧ ( ( ( ( 1 / 3 ) ≤ b ) ) ∧ ( ( ( b ≤ 1 ) ) ∧ ( ( ( 1 ≤ c ) ) ∧ ( ( c ≤ ( 4 / 3 ) ) ) ) ) ) )
```

### algebra_bleqa_apbon2msqrtableqambsqon8b · `MiniF2F.Test.algebra_bleqa_apbon2msqrtableqambsqon8b`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ) ) , ∀ ( _ : ( b ≤ a ) ) , ( ( ( ( a + b ) / 2 ) - ( Real.sqrt ( a * b ) ) ) ≤ ( ( ( a - b ) ^ 2 ) / ( 8 * b ) ) )
```

### algebra_cubrtrp1oncubrtreq3_rcubp1onrcubeq5778 · `MiniF2F.Test.algebra_cubrtrp1oncubrtreq3_rcubp1onrcubeq5778`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( r : ℝ ) , ∀ ( _ : ( ( ( ( r ^ ( ( 1 : ℝ ) / ( 3 : ℝ ) ) ) + ( 1 / ( r ^ ( ( 1 : ℝ ) / ( 3 : ℝ ) ) ) ) ) : ℝ ) = ( 3 : ℝ ) ) ) , ∀ ( _ : ( ( 0 : ℝ ) < ( r : ℝ ) ) ) , ( ( ( ( r ^ 3 ) + ( 1 / ( r ^ 3 ) ) ) : ℝ ) = ( 5778 : ℝ ) )
```

### algebra_ineq_nto1onlt2m1on · `MiniF2F.Test.algebra_ineq_nto1onlt2m1on`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 1 ) ) , ( ( ( n ^ ( 1 / ( n : ℝ ) ) ) : ℝ ) < ( ( 2 - ( 1 / n ) ) : ℝ ) )
```

### algebra_others_exirrpowirrrat · `MiniF2F.Test.algebra_others_exirrpowirrrat`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∃ a b : ℝ , ( ( Irrational a ) ∧ ( ( Irrational b ) ∧ ( ¬ ( Irrational ( a ^ b ) ) ) ) ) )
```

### algebra_sqineq_at2malt1 · `MiniF2F.Test.algebra_sqineq_at2malt1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℝ ) , ( ( a * ( 2 - a ) ) ≤ 1 )
```

### algebra_sqineq_unitcircatbpabsamblt1 · `MiniF2F.Test.algebra_sqineq_unitcircatbpabsamblt1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( ( a ^ 2 ) + ( b ^ 2 ) ) = 1 ) ) , ( ( ( a * b ) + ( Norm.norm ( a - b ) ) ) ≤ 1 )
```

### algebra_sqineq_unitcircatbpamblt1 · `MiniF2F.Test.algebra_sqineq_unitcircatbpamblt1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( ( a ^ 2 ) + ( b ^ 2 ) ) = 1 ) ) , ( ( ( a * b ) + ( a - b ) ) ≤ 1 )
```

### algebra_sum1onsqrt2to1onsqrt10000lt198 · `MiniF2F.Test.algebra_sum1onsqrt2to1onsqrt10000lt198`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∑ k ∈ Finset.Icc ( 2 : ℕ ) 10000 , ( 1 / ( Real.sqrt k ) ) ) < 198 )
```

### induction_1pxpownlt1pnx · `MiniF2F.Test.induction_1pxpownlt1pnx`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( n : ℕ ) , ∀ ( _ : ( ( - 1 ) < x ) ) , ∀ ( _ : ( 0 < n ) ) , ( ( 1 + ( n * x ) ) ≤ ( ( 1 + x ) ^ n ) )
```

### induction_11div10tonmn1ton · `MiniF2F.Test.induction_11div10tonmn1ton`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ( 11 ∣ ( ( 10 ^ n ) - ( ( - 1 ) ^ n ) ) )
```

### induction_12dvd4expnp1p20 · `MiniF2F.Test.induction_12dvd4expnp1p20`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ( 12 ∣ ( ( 4 ^ ( n + 1 ) ) + 20 ) )
```

### induction_nfactltnexpnm1ngt3 · `MiniF2F.Test.induction_nfactltnexpnm1ngt3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∀ ( n : ℕ ) , 3 ≤ n → ( ( Nat.factorial n ) < ( n ^ ( IRStatement.natSub n 1 ) ) ) )
```

### induction_pord1p1on2powklt5on2 · `MiniF2F.Test.induction_pord1p1on2powklt5on2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ( ( ( ∏ k ∈ Finset.Icc ( 1 : ℕ ) n , ( ( 1 : ℝ ) + ( ( 1 : ℝ ) / ( ( 2 : ℝ ) ^ k ) ) ) ) : ℝ ) < ( ( 5 / 2 ) : ℝ ) )
```

### induction_pprime_pdvdapowpma · `MiniF2F.Test.induction_pprime_pdvdapowpma`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p a : ℕ ) , ∀ ( _ : ( 0 < a ) ) , ∀ ( _ : ( Nat.Prime p ) ) , ( p ∣ ( IRStatement.natSub ( a ^ p ) a ) )
```

### induction_prod1p1onk3le3m1onn · `MiniF2F.Test.induction_prod1p1onk3le3m1onn`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ( ( ( ∏ k ∈ Finset.Icc ( 1 : ℕ ) n , ( 1 + ( 1 / ( ( k : ℝ ) ^ 3 ) ) ) ) : ℝ ) ≤ ( ( 3 - ( 1 / n ) ) : ℝ ) )
```

### induction_sumkexp3eqsumksq · `MiniF2F.Test.induction_sumkexp3eqsumksq`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ( ( ∑ k ∈ ( Finset.range n ) , ( k ^ 3 ) ) = ( ( ∑ k ∈ ( Finset.range n ) , k ) ^ 2 ) )
```

### numbertheory_2pownm1prime_nprime · `MiniF2F.Test.numbertheory_2pownm1prime_nprime`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ∀ ( _ : ( Nat.Prime ( IRStatement.natSub ( 2 ^ n ) 1 ) ) ) , ( Nat.Prime n )
```

### numbertheory_3pow2pownm1mod2pownp3eq2pownp2 · `MiniF2F.Test.numbertheory_3pow2pownm1mod2pownp3eq2pownp2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ( ( ( IRStatement.natSub ( 3 ^ ( 2 ^ n ) ) 1 ) % ( 2 ^ ( n + 3 ) ) ) = ( 2 ^ ( n + 2 ) ) )
```

### numbertheory_4x3m7y3neq2003 · `MiniF2F.Test.numbertheory_4x3m7y3neq2003`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℤ ) , ( ( ( 4 * ( x ^ 3 ) ) - ( 7 * ( y ^ 3 ) ) ) ≠ 2003 )
```

### numbertheory_aoddbdiv4asqpbsqmod8eq1 · `MiniF2F.Test.numbertheory_aoddbdiv4asqpbsqmod8eq1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℤ ) , ∀ ( b : ℕ ) , ∀ ( _ : ( Odd a ) ) , ∀ ( _ : ( 4 ∣ b ) ) , ( ( ( ( a ^ 2 ) + ( b ^ 2 ) ) % 8 ) = 1 )
```

### numbertheory_exk2powkeqapb2mulbpa2_aeq1 · `MiniF2F.Test.numbertheory_exk2powkeqapb2mulbpa2_aeq1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℕ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ) ) , ∀ ( _ : ( ∃ k : ℕ , ( ( k > 0 ) ∧ ( ( 2 ^ k ) = ( ( a + ( b ^ 2 ) ) * ( b + ( a ^ 2 ) ) ) ) ) ) ) , ( a = 1 )
```

### numbertheory_fxeq4powxp6powxp9powx_f2powmdvdf2pown · `MiniF2F.Test.numbertheory_fxeq4powxp6powxp9powx_f2powmdvdf2pown`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m n : ℕ ) , ∀ ( f : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ x : ℕ , ( ( f x ) = ( ( ( 4 ^ x ) + ( 6 ^ x ) ) + ( 9 ^ x ) ) ) ) ) , ∀ ( _ : ( ( m > 0 ) ∧ ( n > 0 ) ) ) , ∀ ( _ : ( m ≤ n ) ) , ( ( f ( 2 ^ m ) ) ∣ ( f ( 2 ^ n ) ) )
```

### numbertheory_notequiv2i2jasqbsqdiv8 · `MiniF2F.Test.numbertheory_notequiv2i2jasqbsqdiv8`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ¬ ( ( ∀ ( a b : ℤ ) , ( ( ∃ i j : ℤ , ( ( a = ( 2 * i ) ) ∧ ( b = ( 2 * j ) ) ) ) ↔ ( ∃ k : ℤ , ( ( ( a ^ 2 ) + ( b ^ 2 ) ) = ( 8 * k ) ) ) ) ) ) )
```

### numbertheory_x5neqy2p4 · `MiniF2F.Test.numbertheory_x5neqy2p4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℤ ) , ( ( x ^ 5 ) ≠ ( ( y ^ 2 ) + 4 ) )
```

Grammar regression for TestCustom: 3373/3373 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## ValidAIMEIMO

SHA-256 of the checked page: `58170e6b6b2ea3f8352e7d37eb5784044f2b9434f9ff73f78d0e0b33210d7294`
SHA-256 of the Lean files that declare its statements: `e3c184b7e92044505d30d16d49f12b501d03a8a7333e964f1a5f920eb368c21a`

### aimeII_2001_p3 · `MiniF2F.Valid.aimeII_2001_p3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ( ℕ → ℤ ) ) , ∀ ( _ : ( ( x 1 ) = 211 ) ) , ∀ ( _ : ( ( x 2 ) = 375 ) ) , ∀ ( _ : ( ( x 3 ) = 420 ) ) , ∀ ( _ : ( ( x 4 ) = 523 ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 5 ≤ n → ( ( x n ) = ( ( ( ( x ( IRStatement.natSub n 1 ) ) - ( x ( IRStatement.natSub n 2 ) ) ) + ( x ( IRStatement.natSub n 3 ) ) ) - ( x ( IRStatement.natSub n 4 ) ) ) ) ) ) , ( ( ( ( x 531 ) + ( x 753 ) ) + ( x 975 ) ) = 898 )
```

### aimeII_2020_p6 · `MiniF2F.Valid.aimeII_2020_p6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( t : ( ℕ → ℚ ) ) , ∀ ( _ : ( ( t 1 ) = 20 ) ) , ∀ ( _ : ( ( t 2 ) = 21 ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 3 ≤ n → ( ( t n ) = ( ( ( 5 * ( t ( IRStatement.natSub n 1 ) ) ) + 1 ) / ( 25 * ( t ( IRStatement.natSub n 2 ) ) ) ) ) ) ) , ( ( ( Rat.den ( t 2020 ) ) + ( Rat.num ( t 2020 ) ) ) = 626 )
```

### aimeI_2000_p7 · `MiniF2F.Valid.aimeI_2000_p7`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y z : ℝ ) , ∀ ( m : ℚ ) , ∀ ( _ : ( ( x > 0 ) ∧ ( y > 0 ) ∧ ( z > 0 ) ) ) , ∀ ( _ : ( ( ( x * y ) * z ) = 1 ) ) , ∀ ( _ : ( ( x + ( 1 / z ) ) = 5 ) ) , ∀ ( _ : ( ( y + ( 1 / x ) ) = 29 ) ) , ∀ ( _ : ( ( z + ( 1 / y ) ) = ( Rat.cast m ) ) ) , ∀ ( _ : ( 0 < m ) ) , ( ( ( Rat.den m ) + ( Rat.num m ) ) = 5 )
```

### aime_1983_p9 · `MiniF2F.Valid.aime_1983_p9`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( ( 0 < x ) ∧ ( x < Real.pi ) ) ) , ( IsLeast { r : ℝ | ( ∃ x_1 : ℝ , ∃ ( _ : ( ( 0 < x_1 ) ∧ ( x_1 < Real.pi ) ) ) , ( ( ( ( 9 * ( ( x_1 ^ 2 ) * ( ( Real.sin x_1 ) ^ 2 ) ) ) + 4 ) / ( x_1 * ( Real.sin x_1 ) ) ) = r ) ) } 12 )
```

### aime_1984_p5 · `MiniF2F.Valid.aime_1984_p5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ) ) , ∀ ( _ : ( ( ( Real.logb 8 a ) + ( Real.logb 4 ( b ^ 2 ) ) ) = 5 ) ) , ∀ ( _ : ( ( ( Real.logb 8 b ) + ( Real.logb 4 ( a ^ 2 ) ) ) = 7 ) ) , ( ( a * b ) = 512 )
```

### aime_1984_p15 · `MiniF2F.Valid.aime_1984_p15`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y z w : ℝ ) , ∀ ( _ : ( ( ( ( ( ( x ^ 2 ) / ( ( 2 ^ 2 ) - 1 ) ) + ( ( y ^ 2 ) / ( ( 2 ^ 2 ) - ( 3 ^ 2 ) ) ) ) + ( ( z ^ 2 ) / ( ( 2 ^ 2 ) - ( 5 ^ 2 ) ) ) ) + ( ( w ^ 2 ) / ( ( 2 ^ 2 ) - ( 7 ^ 2 ) ) ) ) = 1 ) ) , ∀ ( _ : ( ( ( ( ( ( x ^ 2 ) / ( ( 4 ^ 2 ) - 1 ) ) + ( ( y ^ 2 ) / ( ( 4 ^ 2 ) - ( 3 ^ 2 ) ) ) ) + ( ( z ^ 2 ) / ( ( 4 ^ 2 ) - ( 5 ^ 2 ) ) ) ) + ( ( w ^ 2 ) / ( ( 4 ^ 2 ) - ( 7 ^ 2 ) ) ) ) = 1 ) ) , ∀ ( _ : ( ( ( ( ( ( x ^ 2 ) / ( ( 6 ^ 2 ) - 1 ) ) + ( ( y ^ 2 ) / ( ( 6 ^ 2 ) - ( 3 ^ 2 ) ) ) ) + ( ( z ^ 2 ) / ( ( 6 ^ 2 ) - ( 5 ^ 2 ) ) ) ) + ( ( w ^ 2 ) / ( ( 6 ^ 2 ) - ( 7 ^ 2 ) ) ) ) = 1 ) ) , ∀ ( _ : ( ( ( ( ( ( x ^ 2 ) / ( ( 8 ^ 2 ) - 1 ) ) + ( ( y ^ 2 ) / ( ( 8 ^ 2 ) - ( 3 ^ 2 ) ) ) ) + ( ( z ^ 2 ) / ( ( 8 ^ 2 ) - ( 5 ^ 2 ) ) ) ) + ( ( w ^ 2 ) / ( ( 8 ^ 2 ) - ( 7 ^ 2 ) ) ) ) = 1 ) ) , ( ( ( ( ( x ^ 2 ) + ( y ^ 2 ) ) + ( z ^ 2 ) ) + ( w ^ 2 ) ) = 36 )
```

### aime_1987_p8 · `MiniF2F.Valid.aime_1987_p8`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsGreatest { n : ℕ | ( ( 0 < n ) ∧ ( ExistsUnique ( fun ( k : ℤ ) => ( ( ( ( 8 / 15 ) : ℝ ) < ( ( n / ( n + k ) ) : ℝ ) ) ∧ ( ( ( n / ( n + k ) ) : ℝ ) < ( ( 7 / 13 ) : ℝ ) ) ) ) ) ) } 112 )
```

### aime_1988_p3 · `MiniF2F.Valid.aime_1988_p3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( 1 < x ) ) , ∀ ( _ : ( ( Real.logb 2 ( Real.logb 8 x ) ) = ( Real.logb 8 ( Real.logb 2 x ) ) ) ) , ( ( ( Real.logb 2 x ) ^ 2 ) = 27 )
```

### aime_1988_p4 · `MiniF2F.Valid.aime_1988_p4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { n : ℕ | ( ∃ a : ( ( Fin n ) → ℝ ) , ( ( ∀ n_1 : ( Fin n ) , ( ( abs ( a n_1 ) ) < 1 ) ) ∧ ( ( ∑ ( k : ( Fin n ) ) , ( abs ( a k ) ) ) = ( 19 + ( abs ( ∑ ( k : ( Fin n ) ) , ( a k ) ) ) ) ) ) ) } 20 )
```

### aime_1990_p2 · `MiniF2F.Valid.aime_1990_p2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( ( 52 + ( 6 * ( Real.sqrt 43 ) ) ) ^ ( ( 3 : ℝ ) / 2 ) ) - ( ( 52 - ( 6 * ( Real.sqrt 43 ) ) ) ^ ( ( 3 : ℝ ) / 2 ) ) ) : ℝ ) = ( 828 : ℝ ) )
```

### aime_1991_p1 · `MiniF2F.Valid.aime_1991_p1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℕ ) , ∀ ( _ : ( ( x > 0 ) ∧ ( y > 0 ) ) ) , ∀ ( _ : ( ( ( x * y ) + ( x + y ) ) = 71 ) ) , ∀ ( _ : ( ( ( ( x ^ 2 ) * y ) + ( x * ( y ^ 2 ) ) ) = 880 ) ) , ( ( ( x ^ 2 ) + ( y ^ 2 ) ) = 146 )
```

### aime_1991_p6 · `MiniF2F.Valid.aime_1991_p6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( r : ℝ ) , ∀ ( _ : ( ( ∑ k ∈ Finset.Icc ( 19 : ℕ ) 91 , ( Int.floor ( r + ( k / 100 ) ) ) ) = 546 ) ) , ( ( Int.floor ( 100 * r ) ) = 743 )
```

### aime_1994_p4 · `MiniF2F.Valid.aime_1994_p4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( _ : ( ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) n , ( Int.floor ( Real.logb 2 k ) ) ) = 1994 ) ) , ( n = 312 )
```

### aime_1996_p5 · `MiniF2F.Valid.aime_1996_p5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c r s t : ℂ ) , ∀ ( f g : ( ℂ → ℂ ) ) , ∀ ( _ : ( ∀ x : ℂ , ( ( f x ) = ( ( ( ( x ^ 3 ) + ( 3 * ( x ^ 2 ) ) ) + ( 4 * x ) ) - 11 ) ) ) ) , ∀ ( _ : ( ∀ x : ℂ , ( ( g x ) = ( ( ( ( x ^ 3 ) + ( r * ( x ^ 2 ) ) ) + ( s * x ) ) + t ) ) ) ) , ∀ ( _ : ( ( Set.preimage f ( { 0 } ) ) = { a , b , c } ) ) , ∀ ( _ : ( ( Set.preimage g ( { 0 } ) ) = { ( a + b ) , ( b + c ) , ( c + a ) } ) ) , ( t = 23 )
```

### aime_1997_p11 · `MiniF2F.Valid.aime_1997_p11`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : @Eq ℝ x ( ( ( ∑ n ∈ Finset.Icc ( 1 : ℕ ) 44 , ( Real.cos ( ( n * Real.pi ) / 180 ) ) ) / ( ∑ n ∈ Finset.Icc ( 1 : ℕ ) 44 , ( Real.sin ( ( n * Real.pi ) / 180 ) ) ) ) ) ) , ( ( Int.floor ( 100 * x ) ) = 241 )
```

### imo_1961_p1 · `MiniF2F.Valid.imo_1961_p1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y z a b : ℝ ) , ∀ ( _ : ( ( ( x + y ) + z ) = a ) ) , ∀ ( _ : ( ( ( ( x ^ 2 ) + ( y ^ 2 ) ) + ( z ^ 2 ) ) = ( b ^ 2 ) ) ) , ∀ ( _ : ( ( x * y ) = ( z ^ 2 ) ) ) , ( ( ( 0 < x ) ) ∧ ( ( ( 0 < y ) ) ∧ ( ( ( 0 < z ) ) ∧ ( ( ( x ≠ y ) ) ∧ ( ( ( y ≠ z ) ) ∧ ( ( z ≠ x ) ) ) ) ) ) ) ↔ ( ( ( 0 < a ) ∧ ( ( ( b ^ 2 ) < ( a ^ 2 ) ) ∧ ( ( a ^ 2 ) < ( 3 * ( b ^ 2 ) ) ) ) ) )
```

### imo_1962_p4 · `MiniF2F.Valid.imo_1962_p4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Set ℝ ) ) , ∀ ( _ : @Eq ( Set ℝ ) S ( { x : ℝ | ( ( ( ( ( Real.cos x ) ^ 2 ) + ( ( Real.cos ( 2 * x ) ) ^ 2 ) ) + ( ( Real.cos ( 3 * x ) ) ^ 2 ) ) = 1 ) } ) ) , ( S = { x : ℝ | ( ∃ m : ℤ , ( ( x = ( ( Real.pi / 2 ) + ( m * Real.pi ) ) ) ∨ ( ( x = ( ( Real.pi / 4 ) + ( ( m * Real.pi ) / 2 ) ) ) ∨ ( ( x = ( ( Real.pi / 6 ) + ( m * Real.pi ) ) ) ∨ ( x = ( ( ( 5 * Real.pi ) / 6 ) + ( m * Real.pi ) ) ) ) ) ) ) } )
```

### imo_1964_p1_1 · `MiniF2F.Valid.imo_1964_p1_1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 7 ∣ ( IRStatement.natSub ( 2 ^ n ) 1 ) ) ) , ( 3 ∣ n )
```

### imo_1964_p1_2 · `MiniF2F.Valid.imo_1964_p1_2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ( ¬ ( ( 7 ∣ ( ( 2 ^ n ) + 1 ) ) ) )
```

### imo_1965_p1 · `MiniF2F.Valid.imo_1965_p1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { x : ℝ | ( ( 0 ≤ x ) ∧ ( x ≤ ( 2 * Real.pi ) ) ∧ ( ( ( 2 * ( Real.cos x ) ) ≤ ( abs ( ( Real.sqrt ( 1 + ( Real.sin ( 2 * x ) ) ) ) - ( Real.sqrt ( 1 - ( Real.sin ( 2 * x ) ) ) ) ) ) ) ∧ ( ( abs ( ( Real.sqrt ( 1 + ( Real.sin ( 2 * x ) ) ) ) - ( Real.sqrt ( 1 - ( Real.sin ( 2 * x ) ) ) ) ) ) ≤ ( Real.sqrt 2 ) ) ) ) } = ( Set.Icc ( Real.pi / 4 ) ( ( 7 * Real.pi ) / 4 ) ) )
```

### imo_1966_p4 · `MiniF2F.Valid.imo_1966_p4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( x : ℝ ) , ∀ ( _ : ( ∀ t : ℕ , ∀ ( _ : ( t ≤ n ) ) , ( ∀ k : ℤ , ( x ≠ ( ( k * Real.pi ) / ( 2 ^ t ) ) ) ) ) ) , ∀ ( _ : ( 0 < n ) ) , ( ( ∑ i ∈ Finset.Icc ( 1 : ℕ ) n , ( 1 / ( Real.sin ( ( 2 ^ i ) * x ) ) ) ) = ( ( 1 / ( Real.tan x ) ) - ( 1 / ( Real.tan ( ( 2 ^ n ) * x ) ) ) ) )
```

### imo_1966_p5 · `MiniF2F.Valid.imo_1966_p5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ( ℕ → ℝ ) ) , ∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( a 1 ) ≠ ( a 2 ) ) ) , ∀ ( _ : ( ( a 1 ) ≠ ( a 3 ) ) ) , ∀ ( _ : ( ( a 1 ) ≠ ( a 4 ) ) ) , ∀ ( _ : ( ( a 2 ) ≠ ( a 3 ) ) ) , ∀ ( _ : ( ( a 2 ) ≠ ( a 4 ) ) ) , ∀ ( _ : ( ( a 3 ) ≠ ( a 4 ) ) ) , ∀ ( _ : ( ( ( ( ( abs ( ( a 1 ) - ( a 2 ) ) ) * ( x 2 ) ) + ( ( abs ( ( a 1 ) - ( a 3 ) ) ) * ( x 3 ) ) ) + ( ( abs ( ( a 1 ) - ( a 4 ) ) ) * ( x 4 ) ) ) = 1 ) ) , ∀ ( _ : ( ( ( ( ( abs ( ( a 2 ) - ( a 1 ) ) ) * ( x 1 ) ) + ( ( abs ( ( a 2 ) - ( a 3 ) ) ) * ( x 3 ) ) ) + ( ( abs ( ( a 2 ) - ( a 4 ) ) ) * ( x 4 ) ) ) = 1 ) ) , ∀ ( _ : ( ( ( ( ( abs ( ( a 3 ) - ( a 1 ) ) ) * ( x 1 ) ) + ( ( abs ( ( a 3 ) - ( a 2 ) ) ) * ( x 2 ) ) ) + ( ( abs ( ( a 3 ) - ( a 4 ) ) ) * ( x 4 ) ) ) = 1 ) ) , ∀ ( _ : ( ( ( ( ( abs ( ( a 4 ) - ( a 1 ) ) ) * ( x 1 ) ) + ( ( abs ( ( a 4 ) - ( a 2 ) ) ) * ( x 2 ) ) ) + ( ( abs ( ( a 4 ) - ( a 3 ) ) ) * ( x 3 ) ) ) = 1 ) ) , ∀ ( _ : ( ( ( a 1 ) > ( a 2 ) ) ∧ ( ( a 2 ) > ( a 3 ) ) ∧ ( ( a 3 ) > ( a 4 ) ) ) ) , ( ( ( ( x 2 ) = 0 ) ) ∧ ( ( ( x 3 ) = 0 ) ) ∧ ( ( ( x 1 ) = ( 1 / ( abs ( ( a 1 ) - ( a 4 ) ) ) ) ) ) ∧ ( ( ( x 4 ) = ( 1 / ( abs ( ( a 1 ) - ( a 4 ) ) ) ) ) ) )
```

### imo_1967_p3 · `MiniF2F.Valid.imo_1967_p3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k m n : ℕ ) , ∀ ( c : ( ℕ → ℕ ) ) , ∀ ( _ : ( ( k > 0 ) ∧ ( m > 0 ) ∧ ( n > 0 ) ) ) , ∀ ( _ : ( ∀ s : ℕ , ( ( c s ) = ( s * ( s + 1 ) ) ) ) ) , ∀ ( _ : ( Nat.Prime ( ( k + m ) + 1 ) ) ) , ∀ ( _ : ( ( n + 1 ) < ( ( k + m ) + 1 ) ) ) , ( ( ∏ i ∈ Finset.Icc ( 1 : ℕ ) n , ( ( c i ) : ℤ ) ) ∣ ( ∏ i ∈ Finset.Icc ( 1 : ℕ ) n , ( ( ( c ( m + i ) ) : ℤ ) - ( ( c k ) : ℤ ) ) ) )
```

### imo_1973_p3 · `MiniF2F.Valid.imo_1973_p3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { r : ℝ | ( ∃ a b : ℝ , ∃ ( _ : ( ∃ x : ℝ , ( ( ( ( ( ( x ^ 4 ) + ( a * ( x ^ 3 ) ) ) + ( b * ( x ^ 2 ) ) ) + ( a * x ) ) + 1 ) = 0 ) ) ) , ( ( ( a ^ 2 ) + ( b ^ 2 ) ) = r ) ) } ( 4 / 5 ) )
```

### imo_1974_p5 · `MiniF2F.Valid.imo_1974_p5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { s : ℝ | ( ∃ a b c d : ℝ , ∃ ( _ : ( 0 < a ) ) , ∃ ( _ : ( 0 < b ) ) , ∃ ( _ : ( 0 < c ) ) , ∃ ( _ : ( 0 < d ) ) , ( s = ( ( ( ( a / ( ( a + b ) + d ) ) + ( b / ( ( a + b ) + c ) ) ) + ( c / ( ( b + c ) + d ) ) ) + ( d / ( ( a + c ) + d ) ) ) ) ) } = ( Set.Ioo 1 2 ) )
```

### imo_1977_p5 · `MiniF2F.Valid.imo_1977_p5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { p : ( ℕ × ℕ ) | ( ∃ a b q r : ℕ , ∃ ( _ : ( r < ( a + b ) ) ) , ∃ ( _ : ( ( ( a ^ 2 ) + ( b ^ 2 ) ) = ( ( ( a + b ) * q ) + r ) ) ) , ∃ ( _ : ( ( ( q ^ 2 ) + r ) = 1977 ) ) , ( ( a , b ) = p ) ) } = { ( 37 , 50 ) , ( 7 , 50 ) , ( 50 , 37 ) , ( 50 , 7 ) } )
```

### imo_1978_p5 · `MiniF2F.Valid.imo_1978_p5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( a : ( ℕ → ℕ ) ) , ∀ ( _ : ( Function.Injective a ) ) , ∀ ( _ : ( ( a 0 ) = 0 ) ) , ∀ ( _ : ( 0 < n ) ) , ( ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) n , ( 1 / ( k : ℝ ) ) ) ≤ ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) n , ( ( ( a k ) : ℝ ) / ( ( k : ℝ ) ^ 2 ) ) ) )
```

### imo_1979_p1 · `MiniF2F.Valid.imo_1979_p1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p q : ℕ ) , ∀ ( _ : ( 0 < q ) ) , ∀ ( _ : ( ( ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) 1319 , ( ( ( - 1 ) ^ ( k + 1 ) ) * ( 1 / ( k : ℝ ) ) ) ) : ℝ ) = ( ( p / q ) : ℝ ) ) ) , ( 1979 ∣ p )
```

### imo_1984_p2 · `MiniF2F.Valid.imo_1984_p2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℕ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ) ) , ∀ ( _ : ( ¬ ( ( 7 ∣ a ) ) ) ) , ∀ ( _ : ( ¬ ( ( 7 ∣ b ) ) ) ) , ∀ ( _ : ( ¬ ( ( 7 ∣ ( a + b ) ) ) ) ) , ∀ ( _ : ( ( 7 ^ 7 ) ∣ ( IRStatement.natSub ( IRStatement.natSub ( ( a + b ) ^ 7 ) ( a ^ 7 ) ) ( b ^ 7 ) ) ) ) , ( 19 ≤ ( a + b ) )
```

### imo_1987_p4 · `MiniF2F.Valid.imo_1987_p4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℕ → ℕ ) ) , ( ∃ n : ℕ , ( ( f ( f n ) ) ≠ ( n + 1987 ) ) )
```

### imo_1987_p6 · `MiniF2F.Valid.imo_1987_p6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ℕ ) , ∀ ( _ : 2 ≤ p ) , ∀ ( f : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ x : ℕ , ( ( f x ) = ( ( ( x ^ 2 ) + x ) + p ) ) ) ) , ∀ ( _ : ( ∀ k : ℕ , ∀ ( _ : ( k ≤ ( Nat.floor ( Real.sqrt ( p / 3 ) ) ) ) ) , ( Nat.Prime ( f k ) ) ) ) , ∀ ( i : ℕ ) , ∀ ( _ : ( i ≤ ( IRStatement.natSub p 2 ) ) ) , ( Nat.Prime ( f i ) )
```

### imo_1988_p6 · `MiniF2F.Valid.imo_1988_p6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℕ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ) ) , ∀ ( _ : ( ( ( a * b ) + 1 ) ∣ ( ( a ^ 2 ) + ( b ^ 2 ) ) ) ) , ( ∃ x : ℕ , ( ( ( x ^ 2 ) : ℝ ) = ( ( ( ( a ^ 2 ) + ( b ^ 2 ) ) / ( ( a * b ) + 1 ) ) : ℝ ) ) )
```

### imo_1990_p3 · `MiniF2F.Valid.imo_1990_p3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { n : ℕ | ( ( 1 < n ) ∧ ( ( n ^ 2 ) ∣ ( ( 2 ^ n ) + 1 ) ) ) } = ( { 3 } ) )
```

### imo_1993_p5 · `MiniF2F.Valid.imo_1993_p5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∃ f : ( ℕ → ℕ ) , ( ( ( f 1 ) = 2 ) ) ∧ ( ∀ ( n : ℕ ) , ( ( ( f ( f n ) ) = ( ( f n ) + n ) ) ) ∧ ( ( ∀ n_1 : ℕ , ( ( f n_1 ) < ( f ( n_1 + 1 ) ) ) ) ) ) )
```

### imo_2006_p3 · `MiniF2F.Valid.imo_2006_p3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { M : ℝ | ( ∀ ( a b c : ℝ ) , ( ( abs ( ( ( ( a * b ) * ( ( a ^ 2 ) - ( b ^ 2 ) ) ) + ( ( b * c ) * ( ( b ^ 2 ) - ( c ^ 2 ) ) ) ) + ( ( c * a ) * ( ( c ^ 2 ) - ( a ^ 2 ) ) ) ) ) ≤ ( M * ( ( ( ( a ^ 2 ) + ( b ^ 2 ) ) + ( c ^ 2 ) ) ^ 2 ) ) ) ) } ( ( 9 * ( Real.sqrt 2 ) ) / 32 ) )
```

Grammar regression for ValidAIMEIMO: 3485/3485 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## ValidAMC

SHA-256 of the checked page: `2aa9a985d5cac1e38649a712fbbfe7abab049ee687c9607847ec6866a0dec6c0`
SHA-256 of the Lean files that declare its statements: `e3c184b7e92044505d30d16d49f12b501d03a8a7333e964f1a5f920eb368c21a`

### amc12_2000_p5 · `MiniF2F.Valid.amc12_2000_p5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x p : ℝ ) , ∀ ( _ : ( x < 2 ) ) , ∀ ( _ : ( ( abs ( x - 2 ) ) = p ) ) , ( ( x - p ) = ( 2 - ( 2 * p ) ) )
```

### amc12_2000_p11 · `MiniF2F.Valid.amc12_2000_p11`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( a ≠ 0 ) ∧ ( b ≠ 0 ) ) ) , ∀ ( _ : ( ( a * b ) = ( a - b ) ) ) , ( ( ( ( a / b ) + ( b / a ) ) - ( a * b ) ) = 2 )
```

### amc12_2000_p15 · `MiniF2F.Valid.amc12_2000_p15`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℂ → ℂ ) ) , ∀ ( _ : ( ∀ x : ℂ , ( ( f ( x / 3 ) ) = ( ( ( x ^ 2 ) + x ) + 1 ) ) ) ) , ∀ ( h₁ : ( Fintype ( ↥ ( Set.preimage f ( { 7 } ) ) ) ) ) , ( ( ∑ y ∈ ( Set.toFinset ( Set.preimage f ( { 7 } ) ) ) , ( y / 3 ) ) = ( ( - 1 ) / 9 ) )
```

### amc12_2000_p15.variants.Polynomial · `MiniF2F.Valid.amc12_2000_p15.variants.Polynomial`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( Polynomial ℂ ) ) , ∀ ( _ : ( ( Polynomial.comp f ( ( ( 1 : ℂ ) / 3 ) • Polynomial.X ) ) = ( ( ( Polynomial.X ^ 2 ) + Polynomial.X ) + ( 1 : ( Polynomial ℂ ) ) ) ) ) , ( ( ( ∑ y ∈ ( Set.toFinset ( Polynomial.rootSet ( ( Polynomial.comp f ( ( 3 : ( Polynomial ℂ ) ) * Polynomial.X ) ) - ( 7 : ( Polynomial ℂ ) ) ) ℂ ) ) , y ) : ℂ ) = ( ( ( - 1 ) / 9 ) : ℂ ) )
```

### amc12_2001_p2 · `MiniF2F.Valid.amc12_2001_p2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b n : ℕ ) , ∀ ( _ : ( ( 1 ≤ a ) ∧ ( a ≤ 9 ) ) ) , ∀ ( _ : ( ( 0 ≤ b ) ∧ ( b ≤ 9 ) ) ) , ∀ ( _ : ( n = ( ( 10 * a ) + b ) ) ) , ∀ ( _ : ( n = ( ( ( a * b ) + a ) + b ) ) ) , ( b = 9 )
```

### amc12_2001_p2.variants.digits · `MiniF2F.Valid.amc12_2001_p2.variants.digits`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P S : ( ℕ → ℕ ) ) , ∀ ( _ : ( P = ( fun n => ( List.prod ( Nat.digits 10 n ) ) ) ) ) , ∀ ( _ : ( S = ( fun n => ( List.sum ( Nat.digits 10 n ) ) ) ) ) , ∀ ( N : ℕ ) , ∀ ( _ : ( N = ( ( P N ) + ( S N ) ) ) ) , ( ( List.headI ( Nat.digits 10 N ) ) = 9 )
```

### amc12_2001_p9 · `MiniF2F.Valid.amc12_2001_p9`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ∀ ( _ : ( x > 0 ) ) , ( ∀ y : ℝ , ∀ ( _ : ( y > 0 ) ) , ( ( f ( x * y ) ) = ( ( f x ) / y ) ) ) ) ) , ∀ ( _ : ( ( f 500 ) = 3 ) ) , ( ( f 600 ) = ( 5 / 2 ) )
```

### amc12a_2002_p1 · `MiniF2F.Valid.amc12a_2002_p1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℂ → ℂ ) ) , ∀ ( _ : ( ∀ x : ℂ , ( ( f x ) = ( ( ( ( 2 * x ) + 3 ) * ( x - 4 ) ) + ( ( ( 2 * x ) + 3 ) * ( x - 6 ) ) ) ) ) ) , ∀ ( h₁ : ( Fintype ( ↥ ( Set.preimage f ( { 0 } ) ) ) ) ) , ( ( ∑ y ∈ ( Set.toFinset ( Set.preimage f ( { 0 } ) ) ) , y ) = ( 7 / 2 ) )
```

### amc12a_2002_p1.variants.Polynomial · `MiniF2F.Valid.amc12a_2002_p1.variants.Polynomial`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( Polynomial ℂ ) ) , ∀ ( _ : @Eq ( Polynomial ℂ ) f ( ( ( ( ( 2 * Polynomial.X ) + 3 ) * ( Polynomial.X - 4 ) ) + ( ( ( 2 * Polynomial.X ) + 3 ) * ( Polynomial.X - 6 ) ) ) ) ) , ( ( ∑ y ∈ ( Set.toFinset ( Polynomial.rootSet f ℂ ) ) , y ) = ( 7 / 2 ) )
```

### amc12a_2002_p12 · `MiniF2F.Valid.amc12a_2002_p12`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( k : ℝ ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( ( x ^ 2 ) - ( 63 * x ) ) + k ) ) ) ) , ∀ ( _ : ( ∃ x : ℝ , ( ( f x ) = 0 ) ) ) , ∀ ( _ : ( ( Set.preimage f ( { 0 } ) ) ≤ { x : ℝ | ( ∃ n : ℕ , ( ( n = x ) ∧ ( Nat.Prime n ) ) ) } ) ) , ( k = 122 )
```

### amc12a_2002_p21 · `MiniF2F.Valid.amc12a_2002_p21`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( u : ( ℕ → ℕ ) ) , ∀ ( _ : ( ( u 0 ) = 4 ) ) , ∀ ( _ : ( ( u 1 ) = 7 ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( u ( n + 2 ) ) = ( ( ( u n ) + ( u ( n + 1 ) ) ) % 10 ) ) ) ) , ( IsLeast { n : ℕ | ( ( ∑ k ∈ ( Finset.range n ) , ( u k ) ) > 10000 ) } 1999 )
```

### amc12a_2003_p1 · `MiniF2F.Valid.amc12a_2003_p1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( u v : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( u n ) = ( ( 2 * n ) + 2 ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( v n ) = ( ( 2 * n ) + 1 ) ) ) ) , ( ( IRStatement.natSub ( ∑ k ∈ ( Finset.range ( 2002 + 1 ) ) , ( u k ) ) ( ∑ k ∈ ( Finset.range ( 2002 + 1 ) ) , ( v k ) ) ) = 2003 )
```

### amc12a_2003_p24 · `MiniF2F.Valid.amc12a_2003_p24`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsGreatest { y : ℝ | ( ∃ a b : ℝ , ( ( 1 < b ) ∧ ( b ≤ a ) ∧ ( y = ( ( Real.logb a ( a / b ) ) + ( Real.logb b ( b / a ) ) ) ) ) ) } 0 )
```

### amc12a_2003_p25 · `MiniF2F.Valid.amc12a_2003_p25`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( Set.encard { a : ℝ | ( ∃ b : ℝ , ∃ f : ( ℝ → ℝ ) , ∃ ( _ : ( 0 < b ) ) , ∃ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( Real.sqrt ( ( a * ( x ^ 2 ) ) + ( b * x ) ) ) ) ) ) , ( { x : ℝ | ( 0 ≤ ( ( a * ( x ^ 2 ) ) + ( b * x ) ) ) } = ( Set.image f { x : ℝ | ( 0 ≤ ( ( a * ( x ^ 2 ) ) + ( b * x ) ) ) } ) ) ) } ) = 2 )
```

### amc12a_2008_p2 · `MiniF2F.Valid.amc12a_2008_p2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( ( x * ( ( 1 / 2 ) + ( 2 / 3 ) ) ) = 1 ) ) , ( x = ( 6 / 7 ) )
```

### amc12a_2008_p4 · `MiniF2F.Valid.amc12a_2008_p4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∏ k ∈ Finset.Icc ( 1 : ℕ ) 501 , ( ( ( 4 * ( k : ℝ ) ) + 4 ) / ( 4 * ( k : ℝ ) ) ) ) = 502 )
```

### amc12a_2008_p8 · `MiniF2F.Valid.amc12a_2008_p8`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( _ : ( ( x > 0 ) ∧ ( y > 0 ) ) ) , ∀ ( _ : ( ( y ^ 3 ) = 1 ) ) , ∀ ( _ : ( ( 6 * ( x ^ 2 ) ) = ( 2 * ( 6 * ( y ^ 2 ) ) ) ) ) , ( ( x ^ 3 ) = ( 2 * ( Real.sqrt 2 ) ) )
```

### amc12a_2008_p15 · `MiniF2F.Valid.amc12a_2008_p15`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k : ℕ ) , ∀ ( _ : @Eq ℕ k ( ( ( 2008 ^ 2 ) + ( 2 ^ 2008 ) ) ) ) , ( ( ( ( k ^ 2 ) + ( 2 ^ k ) ) % 10 ) = 6 )
```

### amc12a_2009_p2 · `MiniF2F.Valid.amc12a_2009_p2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( 1 : ℚ ) + ( 1 / ( 1 + ( 1 / ( 1 + 1 ) ) ) ) ) = ( 5 / 3 ) )
```

### amc12a_2009_p5 · `MiniF2F.Valid.amc12a_2009_p5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( ( ( x ^ 3 ) - ( ( ( x + 1 ) * ( x - 1 ) ) * x ) ) = 5 ) ) , ( ( x ^ 3 ) = 125 )
```

### amc12a_2009_p9 · `MiniF2F.Valid.amc12a_2009_p9`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℝ ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f ( x + 3 ) ) = ( ( ( 3 * ( x ^ 2 ) ) + ( 7 * x ) ) + 4 ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( ( a * ( x ^ 2 ) ) + ( b * x ) ) + c ) ) ) ) , ( ( ( a + b ) + c ) = 2 )
```

### amc12a_2009_p15 · `MiniF2F.Valid.amc12a_2009_p15`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ∀ ( _ : ( ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) n , ( k * ( Complex.I ^ k ) ) ) = ( 48 + ( 49 * Complex.I ) ) ) ) , ( n = 97 )
```

### amc12a_2009_p25 · `MiniF2F.Valid.amc12a_2009_p25`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( a 1 ) = 1 ) ) , ∀ ( _ : ( ( a 2 ) = ( 1 / ( Real.sqrt 3 ) ) ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 1 ≤ n → ( ( a ( n + 2 ) ) = ( ( ( a n ) + ( a ( n + 1 ) ) ) / ( 1 - ( ( a n ) * ( a ( n + 1 ) ) ) ) ) ) ) ) , ( ( abs ( a 2009 ) ) = 0 )
```

### amc12a_2010_p10 · `MiniF2F.Valid.amc12a_2010_p10`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p q : ℝ ) , ∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( ( a ( n + 2 ) ) - ( a ( n + 1 ) ) ) = ( ( a ( n + 1 ) ) - ( a n ) ) ) ) ) , ∀ ( _ : ( ( a 1 ) = p ) ) , ∀ ( _ : ( ( a 2 ) = 9 ) ) , ∀ ( _ : ( ( a 3 ) = ( ( 3 * p ) - q ) ) ) , ∀ ( _ : ( ( a 4 ) = ( ( 3 * p ) + q ) ) ) , ( ( a 2010 ) = 8041 )
```

### amc12a_2010_p11 · `MiniF2F.Valid.amc12a_2010_p11`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x b : ℝ ) , ∀ ( _ : ( ( 0 : ℝ ) < ( b : ℝ ) ) ) , ∀ ( _ : ( ( ( 7 ^ ( x + 7 ) ) : ℝ ) = ( ( 8 ^ x ) : ℝ ) ) ) , ∀ ( _ : ( x = ( Real.logb b ( ( 7 : ℝ ) ^ 7 ) ) ) ) , ( ( b : ℝ ) = ( ( 8 / 7 ) : ℝ ) )
```

### amc12a_2010_p22 · `MiniF2F.Valid.amc12a_2010_p22`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { r : ℝ | ( ∃ x : ℝ , ( ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) 119 , ( abs ( ( k * x ) - 1 ) ) ) = r ) ) } 49 )
```

### amc12a_2011_p18 · `MiniF2F.Valid.amc12a_2011_p18`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsGreatest { r : ℝ | ( ∃ x y : ℝ , ∃ ( _ : ( ( ( abs ( x + y ) ) + ( abs ( x - y ) ) ) = 2 ) ) , ( ( ( ( x ^ 2 ) - ( 6 * x ) ) + ( y ^ 2 ) ) = r ) ) } 8 )
```

### amc12a_2013_p7 · `MiniF2F.Valid.amc12a_2013_p7`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( S ( n + 2 ) ) = ( ( S ( n + 1 ) ) + ( S n ) ) ) ) ) , ∀ ( _ : ( ( S 9 ) = 110 ) ) , ∀ ( _ : ( ( S 7 ) = 42 ) ) , ( ( S 4 ) = 10 )
```

### amc12a_2013_p8 · `MiniF2F.Valid.amc12a_2013_p8`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( _ : ( x ≠ 0 ) ) , ∀ ( _ : ( y ≠ 0 ) ) , ∀ ( _ : ( x ≠ y ) ) , ∀ ( _ : ( ( x + ( 2 / x ) ) = ( y + ( 2 / y ) ) ) ) , ( ( x * y ) = 2 )
```

### amc12a_2015_p10 · `MiniF2F.Valid.amc12a_2015_p10`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℤ ) , ∀ ( _ : ( 0 < y ) ) , ∀ ( _ : ( y < x ) ) , ∀ ( _ : ( ( ( x + y ) + ( x * y ) ) = 80 ) ) , ( x = 26 )
```

### amc12a_2016_p2 · `MiniF2F.Valid.amc12a_2016_p2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( ( ( ( 10 ^ x ) * ( 100 ^ ( 2 * x ) ) ) : ℝ ) = ( ( 1000 ^ 5 ) : ℝ ) ) ) , ( ( x : ℝ ) = ( 3 : ℝ ) )
```

### amc12a_2016_p3 · `MiniF2F.Valid.amc12a_2016_p3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ → ℝ ) ) , ∀ ( _ : ( ∀ ( x y : ℝ ) , ( ∀ ( _ : ( y ≠ 0 ) ) , ( ( f x y ) = ( x - ( y * ( Int.floor ( x / y ) ) ) ) ) ) ) ) , ( ( f ( 3 / 8 ) ( - ( 2 / 5 ) ) ) = ( - ( 1 / 40 ) ) )
```

### amc12a_2017_p2 · `MiniF2F.Valid.amc12a_2017_p2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( _ : ( x ≠ 0 ) ) , ∀ ( _ : ( y ≠ 0 ) ) , ∀ ( _ : ( ( x + y ) = ( 4 * ( x * y ) ) ) ) , ( ( ( 1 / x ) + ( 1 / y ) ) = 4 )
```

### amc12a_2017_p7 · `MiniF2F.Valid.amc12a_2017_p7`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( f 1 ) = 2 ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ∀ ( _ : ( ( 1 < n ) ∧ ( Even n ) ) ) , ( ( f n ) = ( ( f ( IRStatement.natSub n 1 ) ) + 1 ) ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ∀ ( _ : ( ( 1 < n ) ∧ ( Odd n ) ) ) , ( ( f n ) = ( ( f ( IRStatement.natSub n 2 ) ) + 2 ) ) ) ) ) , ( ( f 2017 ) = 2018 )
```

### amc12a_2019_p9 · `MiniF2F.Valid.amc12a_2019_p9`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℚ ) ) , ∀ ( _ : ( ( a 1 ) = 1 ) ) , ∀ ( _ : ( ( a 2 ) = ( 3 / 7 ) ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 3 ≤ n → ( ( a n ) = ( ( ( a ( IRStatement.natSub n 2 ) ) * ( a ( IRStatement.natSub n 1 ) ) ) / ( ( 2 * ( a ( IRStatement.natSub n 2 ) ) ) - ( a ( IRStatement.natSub n 1 ) ) ) ) ) ) ) , ( ( ( Rat.den ( a 2019 ) ) + ( Rat.num ( a 2019 ) ) ) = 8078 )
```

### amc12a_2019_p21 · `MiniF2F.Valid.amc12a_2019_p21`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( z : ℂ ) , ∀ ( _ : @Eq ℂ z ( ( ( 1 + Complex.I ) / ( Real.sqrt 2 ) ) ) ) , ( ( ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) 12 , ( z ^ ( k ^ 2 ) ) ) * ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) 12 , ( 1 / ( z ^ ( k ^ 2 ) ) ) ) ) = 36 )
```

### amc12a_2020_p13 · `MiniF2F.Valid.amc12a_2020_p13`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℕ ) , ∀ ( n : ℝ ) , ∀ ( _ : ( ( 1 : ℝ ) < ( n : ℝ ) ) ) , ∀ ( _ : ( ( a > 1 ) ∧ ( b > 1 ) ∧ ( c > 1 ) ) ) , ∀ ( _ : ( ( ( n * ( ( n * ( n ^ ( 1 / ( c : ℝ ) ) ) ) ^ ( 1 / ( b : ℝ ) ) ) ) ^ ( 1 / ( a : ℝ ) ) ) = ( ( n ^ 25 ) ^ ( ( 1 : ℝ ) / 36 ) ) ) ) , ( b = 3 )
```

### amc12a_2020_p21 · `MiniF2F.Valid.amc12a_2020_p21`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( n ∈ S ) ↔ ( ( 5 ∣ n ) ∧ ( ( Nat.lcm ( Nat.factorial 5 ) n ) = ( 5 * ( Nat.gcd ( Nat.factorial 10 ) n ) ) ) ) ) ) ) , ( ( Finset.card S ) = 48 )
```

### amc12a_2021_p7 · `MiniF2F.Valid.amc12a_2021_p7`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { v : ℝ | ( ∃ x y : ℝ , ( ( ( ( ( x * y ) - 1 ) ^ 2 ) + ( ( x + y ) ^ 2 ) ) = v ) ) } 1 )
```

### amc12b_2002_p3 · `MiniF2F.Valid.amc12b_2002_p3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( n ∈ S ) ↔ ( ( 0 < n ) ∧ ( Nat.Prime ( IRStatement.natSub ( ( n ^ 2 ) + 2 ) ( 3 * n ) ) ) ) ) ) ) , ( ( Finset.card S ) = 1 )
```

### amc12b_2002_p6 · `MiniF2F.Valid.amc12b_2002_p6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( a ≠ 0 ) ∧ ( b ≠ 0 ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( ( ( x ^ 2 ) + ( a * x ) ) + b ) = ( ( x - a ) * ( x - b ) ) ) ) ) , ( ( a , b ) = ( 1 , ( - 2 ) ) )
```

### amc12b_2002_p11 · `MiniF2F.Valid.amc12b_2002_p11`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℕ ) , ∀ ( _ : ( Nat.Prime a ) ) , ∀ ( _ : ( Nat.Prime b ) ) , ∀ ( _ : ( Nat.Prime ( a + b ) ) ) , ∀ ( _ : ( Nat.Prime ( IRStatement.natSub a b ) ) ) , ( Nat.Prime ( ( a + b ) + ( ( IRStatement.natSub a b ) + ( a + b ) ) ) )
```

### amc12b_2003_p6 · `MiniF2F.Valid.amc12b_2003_p6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a r : ℝ ) , ∀ ( u : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ k : ℕ , ( ( u k ) = ( a * ( r ^ k ) ) ) ) ) , ∀ ( _ : ( ( u 1 ) = 2 ) ) , ∀ ( _ : ( ( u 3 ) = 6 ) ) , let a_1 := ( 2 / ( Real.sqrt 3 ) ) ; ( ( ( u 0 ) = a_1 ) ∨ ( ( u 0 ) = ( - a_1 ) ) )
```

### amc12b_2003_p9 · `MiniF2F.Valid.amc12b_2003_p9`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( a * x ) + b ) ) ) ) , ∀ ( _ : ( ( ( f 6 ) - ( f 2 ) ) = 12 ) ) , ( ( ( f 12 ) - ( f 2 ) ) = 30 )
```

### amc12b_2003_p17 · `MiniF2F.Valid.amc12b_2003_p17`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( _ : ( ( x > 0 ) ∧ ( y > 0 ) ) ) , ∀ ( _ : ( ( Real.log ( x * ( y ^ 3 ) ) ) = 1 ) ) , ∀ ( _ : ( ( Real.log ( ( x ^ 2 ) * y ) ) = 1 ) ) , ( ( Real.log ( x * y ) ) = ( 3 / 5 ) )
```

### amc12b_2004_p3 · `MiniF2F.Valid.amc12b_2004_p3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℕ ) , ∀ ( _ : ( ( ( 2 ^ x ) * ( 3 ^ y ) ) = 1296 ) ) , ( ( x + y ) = 8 )
```

### amc12b_2020_p5 · `MiniF2F.Valid.amc12b_2020_p5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℕ ) , ∀ ( _ : ( ( ( 5 / 8 ) * ( b : ℚ ) ) = ( ( ( 2 / 3 ) * ( a : ℚ ) ) + 7 ) ) ) , ∀ ( _ : ( ( ( b : ℚ ) - ( ( 5 / 8 ) * ( b : ℚ ) ) ) = ( ( ( a : ℚ ) - ( ( 2 / 3 ) * ( a : ℚ ) ) ) + 7 ) ) ) , ( a = 42 )
```

### amc12b_2021_p21 · `MiniF2F.Valid.amc12b_2021_p21`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( x ∈ S ) ↔ ( ( 0 < x ) ∧ ( ( x ^ ( ( 2 : ℝ ) ^ ( Real.sqrt ( 2 : ℝ ) ) ) ) = ( ( Real.sqrt ( 2 : ℝ ) ) ^ ( ( 2 : ℝ ) ^ x ) ) ) ) ) ) ) , ( ( ∑ k ∈ S , k ) ∈ ( Set.Icc ( 2 : ℝ ) ( 6 : ℝ ) ) )
```

### amc12b_2021_p21.variants.tsum · `MiniF2F.Valid.amc12b_2021_p21.variants.tsum`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ℝ ) , ∀ ( _ : @Eq ℝ S ( ( tsum ( fun ( x : ( ↥ { y : ℝ | ( ( 0 < y ) ∧ ( ( y ^ ( ( 2 : ℝ ) ^ ( Real.sqrt ( 2 : ℝ ) ) ) ) = ( ( Real.sqrt ( 2 : ℝ ) ) ^ ( ( 2 : ℝ ) ^ y ) ) ) ) } ) ) => ( x : ℝ ) ) ( SummationFilter.unconditional ( ↥ { y : ℝ | ( ( 0 < y ) ∧ ( ( y ^ ( ( 2 : ℝ ) ^ ( Real.sqrt ( 2 : ℝ ) ) ) ) = ( ( Real.sqrt ( 2 : ℝ ) ) ^ ( ( 2 : ℝ ) ^ y ) ) ) ) } ) ) ) ) ) , ( S ∈ ( Set.Ico ( 2 : ℝ ) ( 6 : ℝ ) ) )
```

Grammar regression for ValidAMC: 4874/4874 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## ValidAlgebra1

SHA-256 of the checked page: `5f0977c6bd40e47c905c4bd08ab5ef3396065a3167c5f767d4b1b1e81b646744`
SHA-256 of the Lean files that declare its statements: `e3c184b7e92044505d30d16d49f12b501d03a8a7333e964f1a5f920eb368c21a`

### mathd_algebra_10 · `MiniF2F.Valid.mathd_algebra_10`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( abs ( ( ( ( 120 : ℝ ) / 100 ) * 30 ) - ( ( 130 / 100 ) * 20 ) ) ) : ℝ ) = ( 10 : ℝ ) )
```

### mathd_algebra_11 · `MiniF2F.Valid.mathd_algebra_11`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( a ≠ b ) ) , ∀ ( _ : ( a ≠ ( 2 * b ) ) ) , ∀ ( _ : ( ( ( ( 4 * a ) + ( 3 * b ) ) / ( a - ( 2 * b ) ) ) = 5 ) ) , ( ( ( a + ( 11 * b ) ) / ( a - b ) ) = 2 )
```

### mathd_algebra_13 · `MiniF2F.Valid.mathd_algebra_13`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ∀ x : ℝ , ( ∀ ( _ : ( ( ( x - 3 ) ≠ 0 ) ∧ ( ( x - 5 ) ≠ 0 ) ) ) , ( ( ( 4 * x ) / ( ( ( x ^ 2 ) - ( 8 * x ) ) + 15 ) ) = ( ( a / ( x - 3 ) ) + ( b / ( x - 5 ) ) ) ) ) ) ) , ( ( a , b ) = ( ( - 6 ) , 10 ) )
```

### mathd_algebra_15 · `MiniF2F.Valid.mathd_algebra_15`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( s : ( ℕ → ( ℕ → ℕ ) ) ) , ∀ ( _ : ( ∀ ( a b : ℕ ) , ( ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ) ) , ( ( s a b ) = ( ( a ^ b ) + ( b ^ a ) ) ) ) ) ) , ( ( s 2 6 ) = 100 )
```

### mathd_algebra_22 · `MiniF2F.Valid.mathd_algebra_22`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( Real.logb ( 5 ^ 2 ) ( 5 ^ 4 ) ) = 2 )
```

### mathd_algebra_28 · `MiniF2F.Valid.mathd_algebra_28`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsGreatest { c : ℝ | ( ∃ x : ℝ , ( ( ( ( 2 * ( x ^ 2 ) ) + ( 5 * x ) ) + c ) = 0 ) ) } ( 25 / 8 ) )
```

### mathd_algebra_31 · `MiniF2F.Valid.mathd_algebra_31`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : NNReal ) , ∀ ( u : ( ℕ → NNReal ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( u ( n + 1 ) ) = ( NNReal.sqrt ( x + ( u n ) ) ) ) ) ) , ∀ ( _ : ( Filter.Tendsto u Filter.atTop ( nhds 9 ) ) ) , ( 9 = ( NNReal.sqrt ( x + 9 ) ) )
```

### mathd_algebra_35 · `MiniF2F.Valid.mathd_algebra_35`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p q : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( p x ) = ( 2 - ( x ^ 2 ) ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ∀ ( _ : ( x ≠ 0 ) ) , ( ( q x ) = ( 6 / x ) ) ) ) , ( ( p ( q 2 ) ) = ( - 7 ) )
```

### mathd_algebra_37 · `MiniF2F.Valid.mathd_algebra_37`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( _ : ( ( x + y ) = 7 ) ) , ∀ ( _ : ( ( ( 3 * x ) + y ) = 45 ) ) , ( ( ( x ^ 2 ) - ( y ^ 2 ) ) = 217 )
```

### mathd_algebra_43 · `MiniF2F.Valid.mathd_algebra_43`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( a * x ) + b ) ) ) ) , ∀ ( _ : ( ( f 7 ) = 4 ) ) , ∀ ( _ : ( ( f 6 ) = 3 ) ) , ( ( f 3 ) = 0 )
```

### mathd_algebra_48 · `MiniF2F.Valid.mathd_algebra_48`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( q e : ℂ ) , ∀ ( _ : ( q = ( 9 - ( 4 * Complex.I ) ) ) ) , ∀ ( _ : ( e = ( ( - 3 ) - ( 4 * Complex.I ) ) ) ) , ( ( q - e ) = 12 )
```

### mathd_algebra_51 · `MiniF2F.Valid.mathd_algebra_51`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ) ) , ∀ ( _ : ( ( a + b ) = 35 ) ) , ∀ ( _ : ( a = ( ( 2 / 5 ) * b ) ) ) , ( ( b - a ) = 15 )
```

### mathd_algebra_55 · `MiniF2F.Valid.mathd_algebra_55`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( q p : ℝ ) , ∀ ( _ : ( q = ( ( ( ( ( ( 2 - 4 ) + 6 ) - 8 ) + 10 ) - 12 ) + 14 ) ) ) , ∀ ( _ : ( p = ( ( ( ( ( ( 3 - 6 ) + 9 ) - 12 ) + 15 ) - 18 ) + 21 ) ) ) , ( ( q / p ) = ( 2 / 3 ) )
```

### mathd_algebra_59 · `MiniF2F.Valid.mathd_algebra_59`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( b : ℝ ) , ∀ ( _ : ( ( ( ( 4 ^ b ) + ( 2 ^ 3 ) ) : ℝ ) = ( 12 : ℝ ) ) ) , ( ( b : ℝ ) = ( 1 : ℝ ) )
```

### mathd_algebra_67 · `MiniF2F.Valid.mathd_algebra_67`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f g : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( 5 * x ) + 3 ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( g x ) = ( ( x ^ 2 ) - 2 ) ) ) ) , ( ( g ( f ( - 1 ) ) ) = 2 )
```

### mathd_algebra_69 · `MiniF2F.Valid.mathd_algebra_69`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( rows seats : ℕ ) , ∀ ( _ : ( ( rows * seats ) = 450 ) ) , ∀ ( _ : ( ( ( rows + 5 ) * ( IRStatement.natSub seats 3 ) ) = 450 ) ) , ( rows = 25 )
```

### mathd_algebra_73 · `MiniF2F.Valid.mathd_algebra_73`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p q r x : ℂ ) , ∀ ( _ : ( ( ( x - p ) * ( x - q ) ) = ( ( r - p ) * ( r - q ) ) ) ) , ∀ ( _ : ( x ≠ r ) ) , ( x = ( ( p + q ) - r ) )
```

### mathd_algebra_77 · `MiniF2F.Valid.mathd_algebra_77`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ( a ≠ 0 ) ∧ ( ( b ≠ 0 ) ∧ ( a ≠ b ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( ( x ^ 2 ) + ( a * x ) ) + b ) ) ) ) , ∀ ( _ : ( ( f a ) = 0 ) ) , ∀ ( _ : ( ( f b ) = 0 ) ) , ( ( a = 1 ) ∧ ( b = ( - 2 ) ) )
```

### mathd_algebra_96 · `MiniF2F.Valid.mathd_algebra_96`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y z a : ℝ ) , ∀ ( _ : ( ( x > 0 ) ∧ ( y > 0 ) ∧ ( z > 0 ) ) ) , ∀ ( _ : ( ( ( Real.log x ) - ( Real.log y ) ) = a ) ) , ∀ ( _ : ( ( ( Real.log y ) - ( Real.log z ) ) = 15 ) ) , ∀ ( _ : ( ( ( Real.log z ) - ( Real.log x ) ) = ( - 7 ) ) ) , ( a = ( - 8 ) )
```

### mathd_algebra_101 · `MiniF2F.Valid.mathd_algebra_101`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { x : ℝ | ( ( ( ( x ^ 2 ) - ( 5 * x ) ) - 4 ) ≤ 10 ) } = ( Set.Icc ( - 2 ) 7 ) )
```

### mathd_algebra_104 · `MiniF2F.Valid.mathd_algebra_104`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( ( 125 / 8 ) = ( x / 12 ) ) ) , ( x = ( 375 / 2 ) )
```

### mathd_algebra_109 · `MiniF2F.Valid.mathd_algebra_109`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( ( 3 * a ) + ( 2 * b ) ) = 12 ) ) , ∀ ( _ : ( a = 4 ) ) , ( b = 0 )
```

### mathd_algebra_110 · `MiniF2F.Valid.mathd_algebra_110`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( q e : ℂ ) , ∀ ( _ : ( q = ( 2 - ( 2 * Complex.I ) ) ) ) , ∀ ( _ : ( e = ( 5 + ( 5 * Complex.I ) ) ) ) , ( ( q * e ) = 20 )
```

### mathd_algebra_116 · `MiniF2F.Valid.mathd_algebra_116`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k : ℝ ) , ∀ ( x : ℝ ) , ∀ ( _ : @Eq ℝ x ( ( ( 13 - ( Real.sqrt 131 ) ) / 4 ) ) ) , ∀ ( _ : ( ( ( ( 2 * ( x ^ 2 ) ) - ( 13 * x ) ) + k ) = 0 ) ) , ( k = ( 19 / 4 ) )
```

### mathd_algebra_119 · `MiniF2F.Valid.mathd_algebra_119`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( d e : ℝ ) , ∀ ( _ : ( ( 2 * d ) = ( ( 17 * e ) - 8 ) ) ) , ∀ ( _ : ( ( 2 * e ) = ( d - 9 ) ) ) , ( e = 2 )
```

### mathd_algebra_123 · `MiniF2F.Valid.mathd_algebra_123`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℕ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ) ) , ∀ ( _ : ( ( a + b ) = 20 ) ) , ∀ ( _ : ( a = ( 3 * b ) ) ) , ( ( IRStatement.natSub a b ) = 10 )
```

### mathd_algebra_126 · `MiniF2F.Valid.mathd_algebra_126`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( _ : ( ( 2 * 3 ) = ( x - 9 ) ) ) , ∀ ( _ : ( ( 2 * ( - 5 ) ) = ( y + 1 ) ) ) , ( ( x , y ) = ( 15 , ( - 11 ) ) )
```

### mathd_algebra_126.variants.lineMap · `MiniF2F.Valid.mathd_algebra_126.variants.lineMap`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( _ : ( ( ( ir_named% AffineMap.lineMap [k] ℝ ( x , y ) ( ( - 9 ) , 1 ) ) ( 1 / 2 ) ) = ( 3 , ( - 5 ) ) ) ) , ( ( x , y ) = ( 15 , ( - 11 ) ) )
```

### mathd_algebra_131 · `MiniF2F.Valid.mathd_algebra_131`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( ( 2 * ( x ^ 2 ) ) - ( 7 * x ) ) + 2 ) ) ) ) , ∀ ( _ : ( ( f a ) = 0 ) ) , ∀ ( _ : ( ( f b ) = 0 ) ) , ∀ ( _ : ( a ≠ b ) ) , ( ( ( 1 / ( a - 1 ) ) + ( 1 / ( b - 1 ) ) ) = ( - 1 ) )
```

### mathd_algebra_132 · `MiniF2F.Valid.mathd_algebra_132`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( f g : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x_1 : ℝ , ( ( f x_1 ) = ( x_1 + 2 ) ) ) ) , ∀ ( _ : ( ∀ x_1 : ℝ , ( ( g x_1 ) = ( x_1 ^ 2 ) ) ) ) , ∀ ( _ : ( ( f ( g x ) ) = ( g ( f x ) ) ) ) , ( x = ( ( - 1 ) / 2 ) )
```

### mathd_algebra_140 · `MiniF2F.Valid.mathd_algebra_140`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℝ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( ( ( 24 * ( x ^ 2 ) ) - ( 19 * x ) ) - 35 ) = ( ( ( a * x ) - 5 ) * ( ( 2 * ( b * x ) ) + c ) ) ) ) ) , ( ( ( a * b ) - ( 3 * c ) ) = ( - 9 ) )
```

### mathd_algebra_144 · `MiniF2F.Valid.mathd_algebra_144`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c d : ℕ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ∧ ( d > 0 ) ) ) , ∀ ( _ : ( ( ( c - b ) : ℤ ) = ( d : ℤ ) ) ) , ∀ ( _ : ( ( ( b - a ) : ℤ ) = ( d : ℤ ) ) ) , ∀ ( _ : ( ( ( a + b ) + c ) = 60 ) ) , ∀ ( _ : ( ( a + b ) > c ) ) , ( d < 10 )
```

### mathd_algebra_149 · `MiniF2F.Valid.mathd_algebra_149`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ∀ ( _ : ( x < ( - 5 ) ) ) , ( ( f x ) = ( ( x ^ 2 ) + 5 ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ∀ ( _ : ( x ≥ ( - 5 ) ) ) , ( ( f x ) = ( ( 3 * x ) - 8 ) ) ) ) , ∀ ( h₂ : ( Fintype ( ↥ ( Set.preimage f ( { 10 } ) ) ) ) ) , ( ( ∑ k ∈ ( Set.toFinset ( Set.preimage f ( { 10 } ) ) ) , k ) = 6 )
```

### mathd_algebra_151 · `MiniF2F.Valid.mathd_algebra_151`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( Int.ceil ( Real.sqrt 27 ) ) - ( Int.floor ( Real.sqrt 26 ) ) ) = 1 )
```

### mathd_algebra_159 · `MiniF2F.Valid.mathd_algebra_159`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( b : ℝ ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( ( ( ( 3 * ( x ^ 4 ) ) - ( 7 * ( x ^ 3 ) ) ) + ( 2 * ( x ^ 2 ) ) ) - ( b * x ) ) + 1 ) ) ) ) , ∀ ( _ : ( ( f 1 ) = 1 ) ) , ( b = ( - 2 ) )
```

Grammar regression for ValidAlgebra1: 3477/3477 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## ValidAlgebra2

SHA-256 of the checked page: `279f2878593b49f92629462ab814a0172085ad51359b56255635875650ac151e`
SHA-256 of the Lean files that declare its statements: `e3c184b7e92044505d30d16d49f12b501d03a8a7333e964f1a5f920eb368c21a`

### mathd_algebra_181 · `MiniF2F.Valid.mathd_algebra_181`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℝ ) , ∀ ( _ : ( n ≠ 3 ) ) , ∀ ( _ : ( ( ( n + 5 ) / ( n - 3 ) ) = 2 ) ) , ( n = 11 )
```

### mathd_algebra_182 · `MiniF2F.Valid.mathd_algebra_182`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( y : ℂ ) , ( ( 7 * ( ( 3 * y ) + 2 ) ) = ( ( 21 * y ) + 14 ) )
```

### mathd_algebra_185 · `MiniF2F.Valid.mathd_algebra_185`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( s : ( Finset ℤ ) ) , ∀ ( f : ( ℤ → ℤ ) ) , ∀ ( _ : ( ∀ x : ℤ , ( ( f x ) = ( abs ( x + 4 ) ) ) ) ) , ∀ ( _ : ( ∀ x : ℤ , ( ( x ∈ s ) ↔ ( ( f x ) < 9 ) ) ) ) , ( ( Finset.card s ) = 17 )
```

### mathd_algebra_190 · `MiniF2F.Valid.mathd_algebra_190`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( ( 3 / 8 ) + ( 7 / 8 ) ) / ( 4 / 5 ) ) : ℝ ) = ( ( 25 / 16 ) : ℝ ) )
```

### mathd_algebra_192 · `MiniF2F.Valid.mathd_algebra_192`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( q e d : ℂ ) , ∀ ( _ : ( q = ( 11 - ( 5 * Complex.I ) ) ) ) , ∀ ( _ : ( e = ( 11 + ( 5 * Complex.I ) ) ) ) , ∀ ( _ : ( d = ( 2 * Complex.I ) ) ) , ( ( ( q * e ) * d ) = ( 292 * Complex.I ) )
```

### mathd_algebra_206 · `MiniF2F.Valid.mathd_algebra_206`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( ( x ^ 2 ) + ( a * x ) ) + b ) ) ) ) , ∀ ( _ : ( ( 2 * a ) ≠ b ) ) , ∀ ( _ : ( ( f ( 2 * a ) ) = 0 ) ) , ∀ ( _ : ( ( f b ) = 0 ) ) , ( ( a + b ) = ( - 1 ) )
```

### mathd_algebra_214 · `MiniF2F.Valid.mathd_algebra_214`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℝ ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( a * ( ( x - 2 ) ^ 2 ) ) + 3 ) ) ) ) , ∀ ( _ : ( ( f 4 ) = 4 ) ) , ( ( f 6 ) = 7 )
```

### mathd_algebra_224 · `MiniF2F.Valid.mathd_algebra_224`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( n ∈ S ) ↔ ( ( ( 7 / 2 ) > ( Real.sqrt n ) ) ∧ ( ( Real.sqrt n ) > 2 ) ) ) ) ) , ( ( Finset.card S ) = 8 )
```

### mathd_algebra_234 · `MiniF2F.Valid.mathd_algebra_234`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( d : ℝ ) , ∀ ( _ : ( ( ( 27 / 125 ) * d ) = ( 9 / 25 ) ) ) , ( ( ( 3 / 5 ) * ( d ^ 3 ) ) = ( 25 / 9 ) )
```

### mathd_algebra_245 · `MiniF2F.Valid.mathd_algebra_245`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( x ≠ 0 ) ) , ( ( ( ( Inv.inv ( 4 / x ) ) * ( ( ( 3 * ( x ^ 3 ) ) / x ) ^ 2 ) ) * ( ( Inv.inv ( 1 / ( 2 * x ) ) ) ^ 3 ) ) = ( 18 * ( x ^ 8 ) ) )
```

### mathd_algebra_251 · `MiniF2F.Valid.mathd_algebra_251`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( x ≠ 0 ) ) , ∀ ( _ : ( ( 3 + ( 1 / x ) ) = ( 7 / x ) ) ) , ( x = 2 )
```

### mathd_algebra_267 · `MiniF2F.Valid.mathd_algebra_267`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( x ≠ 1 ) ) , ∀ ( _ : ( x ≠ ( - 2 ) ) ) , ∀ ( _ : ( ( ( x + 1 ) / ( x - 1 ) ) = ( ( x - 2 ) / ( x + 2 ) ) ) ) , ( x = 0 )
```

### mathd_algebra_282 · `MiniF2F.Valid.mathd_algebra_282`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ∀ ( _ : ( ¬ ( Irrational x ) ) ) , ( ( f x ) = ( abs ( Int.floor x ) ) ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ∀ ( _ : ( Irrational x ) ) , ( ( f x ) = ( ( Int.ceil x ) ^ 2 ) ) ) ) ) , ( ( ( ( ( f ( Real.nthRoot 3 ( - 8 ) ) ) + ( f ( - Real.pi ) ) ) + ( f ( Real.sqrt 50 ) ) ) + ( f ( 9 / 2 ) ) ) = 79 )
```

### mathd_algebra_323 · `MiniF2F.Valid.mathd_algebra_323`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ ≃ ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( Equiv.toFun f x ) = ( ( x ^ 3 ) - 8 ) ) ) ) , ( ( Equiv.invFun f ( Equiv.toFun f ( Equiv.invFun f 19 ) ) ) = 3 )
```

### mathd_algebra_327 · `MiniF2F.Valid.mathd_algebra_327`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { a : ℝ | ( ( ( 1 / 5 ) * ( abs ( 9 + ( 2 * a ) ) ) ) < 1 ) } = ( Set.Icc ( - 7 ) ( - 2 ) ) )
```

### mathd_algebra_393 · `MiniF2F.Valid.mathd_algebra_393`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ ≃ ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( Equiv.toFun f x ) = ( ( 4 * ( x ^ 3 ) ) + 1 ) ) ) ) , ( ( Equiv.invFun f 33 ) = 2 )
```

### mathd_algebra_405 · `MiniF2F.Valid.mathd_algebra_405`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℕ ) ) , ∀ ( _ : ( ∀ x : ℕ , ( ( x ∈ S ) ↔ ( ( 0 < x ) ∧ ( ( ( ( x ^ 2 ) + ( 4 * x ) ) + 4 ) < 20 ) ) ) ) ) , ( ( Finset.card S ) = 2 )
```

### mathd_algebra_410 · `MiniF2F.Valid.mathd_algebra_410`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { y : ℝ | ( ∃ x : ℝ , ( y = ( ( ( x ^ 2 ) - ( 6 * x ) ) + 13 ) ) ) } 4 )
```

### mathd_algebra_421 · `MiniF2F.Valid.mathd_algebra_421`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c d : ℝ ) , ∀ ( _ : ( b = ( ( ( a ^ 2 ) + ( 4 * a ) ) + 6 ) ) ) , ∀ ( _ : ( b = ( ( ( ( 1 / 2 ) * ( a ^ 2 ) ) + a ) + 6 ) ) ) , ∀ ( _ : ( d = ( ( ( c ^ 2 ) + ( 4 * c ) ) + 6 ) ) ) , ∀ ( _ : ( d = ( ( ( ( 1 / 2 ) * ( c ^ 2 ) ) + c ) + 6 ) ) ) , ∀ ( _ : ( ( a , b ) ≠ ( c , d ) ) ) , ∀ ( _ : ( a ≤ c ) ) , ( ( c - a ) = 6 )
```

### mathd_algebra_422 · `MiniF2F.Valid.mathd_algebra_422`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( f : ( ℝ ≃ ℝ ) ) , ∀ ( _ : ( ∀ x_1 : ℝ , ( ( Equiv.toFun f x_1 ) = ( ( 5 * x_1 ) - 12 ) ) ) ) , ∀ ( _ : ( ( Equiv.toFun f ( x + 1 ) ) = ( Equiv.invFun f x ) ) ) , ( x = ( 47 / 24 ) )
```

### mathd_algebra_433 · `MiniF2F.Valid.mathd_algebra_433`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( 3 * ( Real.sqrt ( ( 2 * x ) - 7 ) ) ) - 8 ) ) ) ) , ( ( f 8 ) = 1 )
```

### mathd_algebra_437 · `MiniF2F.Valid.mathd_algebra_437`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( n : ℤ ) , ∀ ( _ : ( ( x ^ 3 ) = ( - 45 ) ) ) , ∀ ( _ : ( ( y ^ 3 ) = ( - 101 ) ) ) , ∀ ( _ : ( n < x ) ) , ∀ ( _ : ( y < n ) ) , ( n = ( - 4 ) )
```

### mathd_algebra_451 · `MiniF2F.Valid.mathd_algebra_451`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ ≃ ℝ ) ) , ∀ ( _ : ( ( Equiv.invFun f ( - 15 ) ) = 0 ) ) , ∀ ( _ : ( ( Equiv.invFun f 0 ) = 3 ) ) , ∀ ( _ : ( ( Equiv.invFun f 3 ) = 9 ) ) , ∀ ( _ : ( ( Equiv.invFun f 9 ) = 20 ) ) , ( ( Equiv.toFun f ( Equiv.toFun f 9 ) ) = 0 )
```

### mathd_algebra_455 · `MiniF2F.Valid.mathd_algebra_455`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( ( 2 * ( 2 * ( 2 * ( 2 * x ) ) ) ) = 48 ) ) , ( x = 3 )
```

### mathd_algebra_462 · `MiniF2F.Valid.mathd_algebra_462`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( ( 1 : ℚ ) / 2 ) + ( 1 / 3 ) ) * ( ( 1 / 2 ) - ( 1 / 3 ) ) ) = ( 5 / 36 ) )
```

### mathd_algebra_480 · `MiniF2F.Valid.mathd_algebra_480`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ∀ ( _ : ( x < 0 ) ) , ( ( f x ) = ( ( - ( x ^ 2 ) ) - 1 ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ∀ ( _ : ( ( 0 ≤ x ) ∧ ( x < 4 ) ) ) , ( ( f x ) = 2 ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ∀ ( _ : ( x ≥ 4 ) ) , ( ( f x ) = ( Real.sqrt x ) ) ) ) , ( ( f Real.pi ) = 2 )
```

### mathd_algebra_482 · `MiniF2F.Valid.mathd_algebra_482`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m n : ℕ ) , ∀ ( k : ℝ ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( Nat.Prime m ) ) , ∀ ( _ : ( Nat.Prime n ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( ( x ^ 2 ) - ( 12 * x ) ) + k ) ) ) ) , ∀ ( _ : ( ( f m ) = 0 ) ) , ∀ ( _ : ( ( f n ) = 0 ) ) , ∀ ( _ : ( m ≠ n ) ) , ( k = 35 )
```

### mathd_algebra_493 · `MiniF2F.Valid.mathd_algebra_493`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( ( x ^ 2 ) - ( 4 * ( Real.sqrt x ) ) ) + 1 ) ) ) ) , ( ( f ( f 4 ) ) = 70 )
```

### mathd_algebra_509 · `MiniF2F.Valid.mathd_algebra_509`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( Real.sqrt ( ( ( ( 5 / ( Real.sqrt 80 ) ) + ( ( Real.sqrt 845 ) / 9 ) ) + ( Real.sqrt 45 ) ) / ( Real.sqrt 5 ) ) ) = ( 13 / 6 ) )
```

### mathd_algebra_510 · `MiniF2F.Valid.mathd_algebra_510`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( _ : ( ( x + y ) = 13 ) ) , ∀ ( _ : ( ( x * y ) = 24 ) ) , ( ( Real.sqrt ( ( x ^ 2 ) + ( y ^ 2 ) ) ) = 11 )
```

### mathd_algebra_536 · `MiniF2F.Valid.mathd_algebra_536`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( Nat.factorial 3 ) * ( ( 2 ^ 3 ) + ( Real.sqrt 9 ) ) ) / 2 ) = 33 )
```

### mathd_algebra_547 · `MiniF2F.Valid.mathd_algebra_547`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( _ : ( x = 5 ) ) , ∀ ( _ : ( y = 2 ) ) , ( ( Real.sqrt ( ( x ^ 3 ) - ( 2 ^ y ) ) ) = 11 )
```

### mathd_algebra_568 · `MiniF2F.Valid.mathd_algebra_568`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℝ ) , ( ( ( ( ( a - 1 ) * ( a + 1 ) ) * ( a + 2 ) ) - ( ( a - 2 ) * ( a + 1 ) ) ) = ( ( a ^ 3 ) + ( a ^ 2 ) ) )
```

### mathd_algebra_616 · `MiniF2F.Valid.mathd_algebra_616`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f g : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( ( x ^ 3 ) + ( 2 * x ) ) + 1 ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( g x ) = ( x - 1 ) ) ) ) , ( ( f ( g 1 ) ) = 1 )
```

Grammar regression for ValidAlgebra2: 3380/3380 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## ValidNumberTheory1

SHA-256 of the checked page: `7e822a18c6a4557f3326d9e62e98ac144c251244fe002877b4f594dd0081864c`
SHA-256 of the Lean files that declare its statements: `e3c184b7e92044505d30d16d49f12b501d03a8a7333e964f1a5f920eb368c21a`

### mathd_numbertheory_13 · `MiniF2F.Valid.mathd_numbertheory_13`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( u v : ℕ ) , ∀ ( S : ( Set ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( n ∈ S ) ↔ ( ( 0 < n ) ∧ ( ( ( 14 * n ) % 100 ) = 46 ) ) ) ) ) , ∀ ( _ : ( IsLeast S u ) ) , ∀ ( _ : ( IsLeast ( S \ ( { u } ) ) v ) ) , ( ( ( ( u : ℚ ) + ( v : ℚ ) ) / 2 ) = 64 )
```

### mathd_numbertheory_22 · `MiniF2F.Valid.mathd_numbertheory_22`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( Finset.card ( Finset.filter ( fun b => ( IsSquare ( ( 10 * b ) + 6 ) ) ) ( Finset.Icc 1 9 ) ) ) = 2 )
```

### mathd_numbertheory_24 · `MiniF2F.Valid.mathd_numbertheory_24`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) 9 , ( 11 ^ k ) ) % 100 ) = 59 )
```

### mathd_numbertheory_24.variants.digits · `MiniF2F.Valid.mathd_numbertheory_24.variants.digits`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( List.getI ( Nat.digits 10 ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) 9 , ( 11 ^ k ) ) ) 1 ) = 5 )
```

### mathd_numbertheory_30 · `MiniF2F.Valid.mathd_numbertheory_30`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( ( ( ( 33818 ^ 2 ) + ( 33819 ^ 2 ) ) + ( 33820 ^ 2 ) ) + ( 33821 ^ 2 ) ) + ( 33822 ^ 2 ) ) % 17 ) = 0 )
```

### mathd_numbertheory_32 · `MiniF2F.Valid.mathd_numbertheory_32`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( n ∈ S ) ↔ ( n ∣ 36 ) ) ) ) , ( ( ∑ k ∈ S , k ) = 91 )
```

### mathd_numbertheory_33 · `MiniF2F.Valid.mathd_numbertheory_33`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∃ ( n : ℕ ) , n < 398 ∧ ( ( ( n * 7 ) % 398 ) = 1 ) )
```

### mathd_numbertheory_33.variants.answer_tag · `MiniF2F.Valid.mathd_numbertheory_33.variants.answer_tag`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( 57 ∈ { n : ℕ | ( ( n < 398 ) ∧ ( ( ( n * 7 ) % 398 ) = 1 ) ) } )
```

### mathd_numbertheory_33.variants.num_eq · `MiniF2F.Valid.mathd_numbertheory_33.variants.num_eq`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n < 398 ) ) , ∀ ( _ : ( ( ( n * 7 ) % 398 ) = 1 ) ) , ( n = 57 )
```

### mathd_numbertheory_35 · `MiniF2F.Valid.mathd_numbertheory_35`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∑ k ∈ ( Nat.divisors ( Nat.sqrt 196 ) ) , k ) = 24 )
```

### mathd_numbertheory_37 · `MiniF2F.Valid.mathd_numbertheory_37`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( Nat.lcm 9999 100001 ) = 90900909 )
```

### mathd_numbertheory_42 · `MiniF2F.Valid.mathd_numbertheory_42`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Set ℕ ) ) , ∀ ( u v : ℕ ) , ∀ ( _ : ( ∀ a : ℕ , ( ( a ∈ S ) ↔ ( ( 0 < a ) ∧ ( ( ( 27 * a ) % 40 ) = 17 ) ) ) ) ) , ∀ ( _ : ( IsLeast S u ) ) , ∀ ( _ : ( IsLeast ( S \ ( { u } ) ) v ) ) , ( ( u + v ) = 62 )
```

### mathd_numbertheory_42.variants.Nat.nth · `MiniF2F.Valid.mathd_numbertheory_42.variants.Nat.nth`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( Nat.nth ( fun a => ( ( 0 < a ) ∧ ( ( ( 27 * a ) % 40 ) = 17 ) ) ) 0 ) + ( Nat.nth ( fun a => ( ( 0 < a ) ∧ ( ( ( 27 * a ) % 40 ) = 17 ) ) ) 1 ) ) = 62 )
```

### mathd_numbertheory_43 · `MiniF2F.Valid.mathd_numbertheory_43`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsGreatest { n : ℕ | ( ( 15 ^ n ) ∣ ( Nat.factorial 942 ) ) } 233 )
```

### mathd_numbertheory_45 · `MiniF2F.Valid.mathd_numbertheory_45`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( Nat.gcd 6432 132 ) + 11 ) = 23 )
```

### mathd_numbertheory_48 · `MiniF2F.Valid.mathd_numbertheory_48`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( b : ℕ ) , ∀ ( _ : ( 0 < b ) ) , ∀ ( _ : ( ( ( ( 3 * ( b ^ 2 ) ) + ( 2 * b ) ) + 1 ) = 57 ) ) , ( b = 4 )
```

### mathd_numbertheory_48.variants.digits · `MiniF2F.Valid.mathd_numbertheory_48.variants.digits`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( b : ℕ ) , ∀ ( _ : ( 0 < b ) ) , ∀ ( _ : ( ( Nat.ofDigits b [ 1 , 2 , 3 ] ) = 57 ) ) , ( b = 4 )
```

### mathd_numbertheory_64 · `MiniF2F.Valid.mathd_numbertheory_64`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { x : ℕ | ( Nat.ModEq 47 ( 30 * x ) 42 ) } 39 )
```

### mathd_numbertheory_81 · `MiniF2F.Valid.mathd_numbertheory_81`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( 71 % 3 ) = 2 )
```

### mathd_numbertheory_84 · `MiniF2F.Valid.mathd_numbertheory_84`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( Int.floor ( ( ( 9 : ℝ ) / ( 160 : ℝ ) ) * ( 100 : ℝ ) ) ) : ℤ ) = ( 5 : ℤ ) )
```

### mathd_numbertheory_92 · `MiniF2F.Valid.mathd_numbertheory_92`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( ( ( 5 * n ) % 17 ) = 8 ) ) , ( ( n % 17 ) = 5 )
```

### mathd_numbertheory_101 · `MiniF2F.Valid.mathd_numbertheory_101`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( 17 * 18 ) % 4 ) = 2 )
```

### mathd_numbertheory_102 · `MiniF2F.Valid.mathd_numbertheory_102`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( 2 ^ 8 ) % 5 ) = 1 )
```

### mathd_numbertheory_109 · `MiniF2F.Valid.mathd_numbertheory_109`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( v : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( v n ) = ( IRStatement.natSub ( 2 * n ) 1 ) ) ) ) , ( ( ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) 100 , ( v k ) ) % 7 ) = 4 )
```

### mathd_numbertheory_110 · `MiniF2F.Valid.mathd_numbertheory_110`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℕ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( b ≤ a ) ) ) , ∀ ( _ : ( ( ( a + b ) % 10 ) = 2 ) ) , ∀ ( _ : ( ( ( ( 2 * a ) + b ) % 10 ) = 1 ) ) , ( ( ( IRStatement.natSub a b ) % 10 ) = 6 )
```

### mathd_numbertheory_126 · `MiniF2F.Valid.mathd_numbertheory_126`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { a : ℕ | ( ∃ x : ℕ , ( ( 0 < x ) ∧ ( ( ( Nat.gcd a 40 ) = ( x + 3 ) ) ∧ ( ( Nat.lcm a 40 ) = ( x * ( x + 3 ) ) ) ) ) ) } 8 )
```

### mathd_numbertheory_132 · `MiniF2F.Valid.mathd_numbertheory_132`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( 2004 % 12 ) = 0 )
```

### mathd_numbertheory_136 · `MiniF2F.Valid.mathd_numbertheory_136`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( ( ( 123 * n ) + 17 ) = 39500 ) ) , ( n = 321 )
```

### mathd_numbertheory_149 · `MiniF2F.Valid.mathd_numbertheory_149`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∑ k ∈ ( Finset.filter ( fun x => ( ( ( x % 8 ) = 5 ) ∧ ( ( x % 6 ) = 3 ) ) ) ( Finset.range ( 49 + 1 ) ) ) , k ) = 66 )
```

### mathd_numbertheory_155 · `MiniF2F.Valid.mathd_numbertheory_155`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( Finset.card ( Finset.filter ( fun x => ( ( x % 19 ) = 7 ) ) ( Finset.Icc 100 999 ) ) ) = 48 )
```

### mathd_numbertheory_156 · `MiniF2F.Valid.mathd_numbertheory_156`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsGreatest { x : ℕ | ( ∃ n : ℕ , ∃ ( _ : ( 0 < n ) ) , ( ( Nat.gcd ( n + 7 ) ( ( 2 * n ) + 1 ) ) = x ) ) } 13 )
```

### mathd_numbertheory_169 · `MiniF2F.Valid.mathd_numbertheory_169`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( Nat.gcd ( Nat.factorial 20 ) 200000 ) = 40000 )
```

### mathd_numbertheory_188 · `MiniF2F.Valid.mathd_numbertheory_188`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( Nat.gcd 180 168 ) = 12 )
```

Grammar regression for ValidNumberTheory1: 3283/3283 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## ValidNumberTheory2

SHA-256 of the checked page: `7ea9caebbdee51298b21cf9496edfb41f6f20cd716e7aff4109f0cb703bbdfbd`
SHA-256 of the Lean files that declare its statements: `e3c184b7e92044505d30d16d49f12b501d03a8a7333e964f1a5f920eb368c21a`

### mathd_numbertheory_198 · `MiniF2F.Valid.mathd_numbertheory_198`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( 5 ^ 2005 ) % 100 ) = 25 )
```

### mathd_numbertheory_200 · `MiniF2F.Valid.mathd_numbertheory_200`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( 139 % 11 ) = 7 )
```

### mathd_numbertheory_202 · `MiniF2F.Valid.mathd_numbertheory_202`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( 19 ^ 19 ) + ( 99 ^ 99 ) ) % 10 ) = 8 )
```

### mathd_numbertheory_202.variants.digits · `MiniF2F.Valid.mathd_numbertheory_202.variants.digits`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( List.headI ( Nat.digits 10 ( ( 19 ^ 19 ) + ( 99 ^ 99 ) ) ) ) = 8 )
```

### mathd_numbertheory_221 · `MiniF2F.Valid.mathd_numbertheory_221`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℕ ) ) , ∀ ( _ : ( ∀ x : ℕ , ( ( x ∈ S ) ↔ ( ( 0 < x ) ∧ ( x < 1000 ) ∧ ( ( Finset.card ( Nat.divisors x ) ) = 3 ) ) ) ) ) , ( ( Finset.card S ) = 11 )
```

### mathd_numbertheory_232 · `MiniF2F.Valid.mathd_numbertheory_232`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y z : ( ZMod 31 ) ) , ∀ ( _ : ( x = ( Inv.inv 3 ) ) ) , ∀ ( _ : ( y = ( Inv.inv 5 ) ) ) , ∀ ( _ : ( z = ( Inv.inv ( x + y ) ) ) ) , ( z = 29 )
```

### mathd_numbertheory_236 · `MiniF2F.Valid.mathd_numbertheory_236`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( 1999 ^ 2000 ) % 5 ) = 1 )
```

### mathd_numbertheory_252 · `MiniF2F.Valid.mathd_numbertheory_252`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( Nat.factorial 7 ) % 23 ) = 3 )
```

### mathd_numbertheory_257 · `MiniF2F.Valid.mathd_numbertheory_257`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℕ ) , ∀ ( _ : ( ( 1 ≤ x ) ∧ ( x ≤ 100 ) ) ) , ∀ ( _ : ( 77 ∣ ( IRStatement.natSub ( ∑ k ∈ ( Finset.range ( 100 + 1 ) ) , k ) x ) ) ) , ( x = 45 )
```

### mathd_numbertheory_269 · `MiniF2F.Valid.mathd_numbertheory_269`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( ( ( 2005 ^ 2 ) + ( 2005 ^ 0 ) ) + ( 2005 ^ 0 ) ) + ( 2005 ^ 5 ) ) % 100 ) = 52 )
```

### mathd_numbertheory_284 · `MiniF2F.Valid.mathd_numbertheory_284`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℕ ) , ∀ ( _ : ( ( 1 ≤ a ) ∧ ( a ≤ 9 ) ∧ ( b ≤ 9 ) ) ) , ∀ ( _ : ( ( ( 10 * a ) + b ) = ( 2 * ( a + b ) ) ) ) , ( ( ( 10 * a ) + b ) = 18 )
```

### mathd_numbertheory_301 · `MiniF2F.Valid.mathd_numbertheory_301`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( j : ℕ ) , ∀ ( _ : ( 0 < j ) ) , ( ( ( 3 * ( ( 7 * j ) + 3 ) ) % 7 ) = 2 )
```

### mathd_numbertheory_303 · `MiniF2F.Valid.mathd_numbertheory_303`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( n ∈ S ) ↔ ( ( 2 ≤ n ) ∧ ( ( Nat.ModEq n 171 80 ) ∧ ( Nat.ModEq n 468 13 ) ) ) ) ) ) , ( ( ∑ k ∈ S , k ) = 111 )
```

### mathd_numbertheory_326 · `MiniF2F.Valid.mathd_numbertheory_326`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( ( ( ( ( n - 1 ) * n ) * ( n + 1 ) ) : ℤ ) = ( 720 : ℤ ) ) ) , ( ( n + 1 ) = 10 )
```

### mathd_numbertheory_335 · `MiniF2F.Valid.mathd_numbertheory_335`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( ( n % 7 ) = 5 ) ) , ( ( ( 5 * n ) % 7 ) = 4 )
```

### mathd_numbertheory_370 · `MiniF2F.Valid.mathd_numbertheory_370`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( ( n % 7 ) = 3 ) ) , ( ( ( ( 2 * n ) + 1 ) % 7 ) = 0 )
```

### mathd_numbertheory_403 · `MiniF2F.Valid.mathd_numbertheory_403`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∑ k ∈ ( Nat.properDivisors 198 ) , k ) = 270 )
```

### mathd_numbertheory_405 · `MiniF2F.Valid.mathd_numbertheory_405`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℕ ) , ∀ ( t : ( ℕ → ℕ ) ) , ∀ ( _ : ( ( t 0 ) = 0 ) ) , ∀ ( _ : ( ( t 1 ) = 1 ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n > 1 ) ) , ( ( t n ) = ( ( t ( IRStatement.natSub n 2 ) ) + ( t ( IRStatement.natSub n 1 ) ) ) ) ) ) , ∀ ( _ : ( Nat.ModEq 16 a 5 ) ) , ∀ ( _ : ( Nat.ModEq 16 b 10 ) ) , ∀ ( _ : ( Nat.ModEq 16 c 15 ) ) , ( ( ( ( ( t a ) + ( t b ) ) + ( t c ) ) % 7 ) = 5 )
```

### mathd_numbertheory_412 · `MiniF2F.Valid.mathd_numbertheory_412`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℕ ) , ∀ ( _ : ( ( x % 19 ) = 4 ) ) , ∀ ( _ : ( ( y % 19 ) = 7 ) ) , ( ( ( ( ( x + 1 ) ^ 2 ) * ( ( y + 5 ) ^ 3 ) ) % 19 ) = 13 )
```

### mathd_numbertheory_458 · `MiniF2F.Valid.mathd_numbertheory_458`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( ( n % 8 ) = 7 ) ) , ( ( n % 4 ) = 3 )
```

### mathd_numbertheory_461 · `MiniF2F.Valid.mathd_numbertheory_461`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : @Eq ℕ n ( ( Finset.card ( Finset.filter ( fun x => ( ( GCDMonoid.gcd x 8 ) = 1 ) ) ( Finset.Icc 1 7 ) ) ) ) ) , ( ( ( 3 ^ n ) % 8 ) = 1 )
```

### mathd_numbertheory_466 · `MiniF2F.Valid.mathd_numbertheory_466`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ∑ k ∈ ( Finset.range ( 10 + 1 ) ) , k ) % 9 ) = 1 )
```

### mathd_numbertheory_530 · `MiniF2F.Valid.mathd_numbertheory_530`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { t : ℕ | ( ∃ n k : ℕ , ( ( n > 0 ) ∧ ( k > 0 ) ∧ ( ( ( ( n : ℚ ) / ( k : ℚ ) ) ∈ ( Set.Ioo 5 6 ) ) ∧ ( t = ( IRStatement.natDiv ( Nat.lcm n k ) ( Nat.gcd n k ) ) ) ) ) ) } 22 )
```

### mathd_numbertheory_543.variants.Finset.card · `MiniF2F.Valid.mathd_numbertheory_543.variants.Finset.card`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( Finset.card ( ( Nat.divisors ( 30 ^ 4 ) ) \ { 1 , ( 30 ^ 4 ) } ) ) = 123 )
```

### mathd_numbertheory_629 · `MiniF2F.Valid.mathd_numbertheory_629`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { t : ℕ | ( ( 0 < t ) ∧ ( ( ( Nat.lcm 12 t ) ^ 3 ) = ( ( 12 * t ) ^ 2 ) ) ) } 18 )
```

### mathd_numbertheory_640 · `MiniF2F.Valid.mathd_numbertheory_640`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( ( ( 91145 + 91146 ) + 91147 ) + 91148 ) % 4 ) = 2 )
```

### mathd_numbertheory_668 · `MiniF2F.Valid.mathd_numbertheory_668`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( L R : ( ZMod 7 ) ) , ∀ ( _ : ( L = ( Inv.inv ( 2 + 3 ) ) ) ) , ∀ ( _ : ( R = ( ( Inv.inv 2 ) + ( Inv.inv 3 ) ) ) ) , ( ( L - R ) = 1 )
```

### mathd_numbertheory_690 · `MiniF2F.Valid.mathd_numbertheory_690`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { a : ℕ | ( ( 0 < a ) ∧ ( ( Nat.ModEq 3 a 2 ) ∧ ( ( Nat.ModEq 5 a 4 ) ∧ ( ( Nat.ModEq 7 a 6 ) ∧ ( Nat.ModEq 9 a 8 ) ) ) ) ) } 314 )
```

### mathd_numbertheory_709 · `MiniF2F.Valid.mathd_numbertheory_709`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ∀ ( _ : ( ( Finset.card ( Nat.divisors ( 2 * n ) ) ) = 28 ) ) , ∀ ( _ : ( ( Finset.card ( Nat.divisors ( 3 * n ) ) ) = 30 ) ) , ( ( Finset.card ( Nat.divisors ( 6 * n ) ) ) = 35 )
```

### mathd_numbertheory_739 · `MiniF2F.Valid.mathd_numbertheory_739`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( Nat.factorial 9 ) % 10 ) = 0 )
```

### mathd_numbertheory_780 · `MiniF2F.Valid.mathd_numbertheory_780`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m x : ℤ ) , ∀ ( _ : ( 10 ≤ m ) ) , ∀ ( _ : ( m ≤ 99 ) ) , ∀ ( _ : ( ( ( 6 * x ) % m ) = 1 ) ) , ∀ ( _ : ( ( ( x - ( 6 ^ 2 ) ) % m ) = 0 ) ) , ( m = 43 )
```

### mathd_numbertheory_961 · `MiniF2F.Valid.mathd_numbertheory_961`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( 2003 % 11 ) = 1 )
```

Grammar regression for ValidNumberTheory2: 3184/3184 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## ValidCustom

SHA-256 of the checked page: `112c6339d607170770feb9947e8116d9e4879480fb16b4b17cc401180b9557f0`
SHA-256 of the Lean files that declare its statements: `e3c184b7e92044505d30d16d49f12b501d03a8a7333e964f1a5f920eb368c21a`

### algebra_2complexrootspoly_xsqp49eqxp7itxpn7i · `MiniF2F.Valid.algebra_2complexrootspoly_xsqp49eqxp7itxpn7i`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℂ ) , ( ( ( x ^ 2 ) + 49 ) = ( ( x + ( 7 * Complex.I ) ) * ( x + ( ( - 7 ) * Complex.I ) ) ) )
```

### algebra_2rootsintpoly_am10tap11eqasqpam110 · `MiniF2F.Valid.algebra_2rootsintpoly_am10tap11eqasqpam110`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℂ ) , ( ( ( a - 10 ) * ( a + 11 ) ) = ( ( ( a ^ 2 ) + a ) - 110 ) )
```

### algebra_2rootspoly_apatapbeq2asqp2ab · `MiniF2F.Valid.algebra_2rootspoly_apatapbeq2asqp2ab`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℂ ) , ( ( ( a + a ) * ( a + b ) ) = ( ( 2 * ( a ^ 2 ) ) + ( 2 * ( a * b ) ) ) )
```

### algebra_2varlineareq_xpeeq7_2xpeeq3_eeq11_xeqn4 · `MiniF2F.Valid.algebra_2varlineareq_xpeeq7_2xpeeq3_eeq11_xeqn4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x e : ℂ ) , ∀ ( _ : ( ( x + e ) = 7 ) ) , ∀ ( _ : ( ( ( 2 * x ) + e ) = 3 ) ) , ( ( e = 11 ) ∧ ( x = ( - 4 ) ) )
```

### algebra_3rootspoly_amdtamctambeqnasqmbpctapcbtdpasqmbpctapcbta · `MiniF2F.Valid.algebra_3rootspoly_amdtamctambeqnasqmbpctapcbtdpasqmbpctapcbta`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( b c d a : ℂ ) , ( ( ( ( a - d ) * ( a - c ) ) * ( a - b ) ) = ( ( - ( ( ( ( a ^ 2 ) - ( ( b + c ) * a ) ) + ( c * b ) ) * d ) ) + ( ( ( ( a ^ 2 ) - ( ( b + c ) * a ) ) + ( c * b ) ) * a ) ) )
```

### algebra_amgm_faxinrrp2msqrt2geq2mxm1div2x · `MiniF2F.Valid.algebra_amgm_faxinrrp2msqrt2geq2mxm1div2x`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( x > 0 ) ) , ( ( 2 - ( Real.sqrt 2 ) ) ≥ ( ( 2 - x ) - ( 1 / ( 2 * x ) ) ) )
```

### algebra_amgm_prod1toneq1_sum1tongeqn · `MiniF2F.Valid.algebra_amgm_prod1toneq1_sum1tongeqn`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → NNReal ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( ( ∏ i ∈ ( Finset.range n ) , ( a i ) ) = 1 ) ) , ( ( ∑ i ∈ ( Finset.range n ) , ( a i ) ) ≥ n )
```

### algebra_amgm_sqrtxymulxmyeqxpy_xpygeq4 · `MiniF2F.Valid.algebra_amgm_sqrtxymulxmyeqxpy_xpygeq4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( _ : ( ( x > 0 ) ∧ ( y > 0 ) ) ) , ∀ ( _ : ( y ≤ x ) ) , ∀ ( _ : ( ( ( Real.sqrt ( x * y ) ) * ( x - y ) ) = ( x + y ) ) ) , ( ( x + y ) ≥ 4 )
```

### algebra_amgm_sumasqdivbsqgeqsumbdiva · `MiniF2F.Valid.algebra_amgm_sumasqdivbsqgeqsumbdiva`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℝ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ) ) , ( ( ( ( ( a ^ 2 ) / ( b ^ 2 ) ) + ( ( b ^ 2 ) / ( c ^ 2 ) ) ) + ( ( c ^ 2 ) / ( a ^ 2 ) ) ) ≥ ( ( ( b / a ) + ( c / b ) ) + ( a / c ) ) )
```

### algebra_apb4leq8ta4pb4 · `MiniF2F.Valid.algebra_apb4leq8ta4pb4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ) ) , ( ( ( a + b ) ^ 4 ) ≤ ( 8 * ( ( a ^ 4 ) + ( b ^ 4 ) ) ) )
```

### algebra_binomnegdiscrineq_10alt28asqp1 · `MiniF2F.Valid.algebra_binomnegdiscrineq_10alt28asqp1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℝ ) , ( ( 10 * a ) ≤ ( ( 28 * ( a ^ 2 ) ) + 1 ) )
```

### algebra_manipexpr_2erprsqpesqeqnrpnesq · `MiniF2F.Valid.algebra_manipexpr_2erprsqpesqeqnrpnesq`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( e r : ℂ ) , ( ( ( 2 * ( e * r ) ) + ( ( e ^ 2 ) + ( r ^ 2 ) ) ) = ( ( ( - r ) + ( - e ) ) ^ 2 ) )
```

### algebra_manipexpr_apbeq2cceqiacpbceqm2 · `MiniF2F.Valid.algebra_manipexpr_apbeq2cceqiacpbceqm2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℂ ) , ∀ ( _ : ( ( a + b ) = ( 2 * c ) ) ) , ∀ ( _ : ( c = Complex.I ) ) , ( ( ( a * c ) + ( b * c ) ) = ( - 2 ) )
```

### algebra_sqineq_2at2pclta2c2p41pc · `MiniF2F.Valid.algebra_sqineq_2at2pclta2c2p41pc`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a c : ℝ ) , ( ( ( 2 * a ) * ( 2 + c ) ) ≤ ( ( ( a ^ 2 ) + ( c ^ 2 ) ) + ( 4 * ( 1 + c ) ) ) )
```

### algebra_sqineq_2unitcircatblt1 · `MiniF2F.Valid.algebra_sqineq_2unitcircatblt1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( ( a ^ 2 ) + ( b ^ 2 ) ) = 2 ) ) , ( ( a * b ) ≤ 1 )
```

### algebra_sqineq_4bap1lt4bsqpap1sq · `MiniF2F.Valid.algebra_sqineq_4bap1lt4bsqpap1sq`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ( ( ( 4 * b ) * ( a + 1 ) ) ≤ ( ( 4 * ( b ^ 2 ) ) + ( ( a + 1 ) ^ 2 ) ) )
```

### algebra_sqineq_36azm9asqle36zsq · `MiniF2F.Valid.algebra_sqineq_36azm9asqle36zsq`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( z a : ℝ ) , ( ( ( 36 * ( a * z ) ) - ( 9 * ( a ^ 2 ) ) ) ≤ ( 36 * ( z ^ 2 ) ) )
```

### algebra_xmysqpymzsqpzmxsqeqxyz_xpypzp6dvdx3y3z3 · `MiniF2F.Valid.algebra_xmysqpymzsqpzmxsqeqxyz_xpypzp6dvdx3y3z3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y z : ℤ ) , ∀ ( _ : ( ( ( ( ( x - y ) ^ 2 ) + ( ( y - z ) ^ 2 ) ) + ( ( z - x ) ^ 2 ) ) = ( ( x * y ) * z ) ) ) , ( ( ( ( x + y ) + z ) + 6 ) ∣ ( ( ( x ^ 3 ) + ( y ^ 3 ) ) + ( z ^ 3 ) ) )
```

### induction_divisibility_3div2tooddnp1 · `MiniF2F.Valid.induction_divisibility_3div2tooddnp1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ( 3 ∣ ( ( 2 ^ ( ( 2 * n ) + 1 ) ) + 1 ) )
```

### induction_divisibility_3divnto3m2n · `MiniF2F.Valid.induction_divisibility_3divnto3m2n`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ( 3 ∣ ( ( n ^ 3 ) + ( 2 * n ) ) )
```

### induction_divisibility_9div10tonm1 · `MiniF2F.Valid.induction_divisibility_9div10tonm1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ( 9 ∣ ( IRStatement.natSub ( 10 ^ n ) 1 ) )
```

### induction_ineq_nsqlefactn · `MiniF2F.Valid.induction_ineq_nsqlefactn`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∀ ( n : ℕ ) , 4 ≤ n → ( ( n ^ 2 ) ≤ ( Nat.factorial n ) ) )
```

### induction_seq_mul2pnp1 · `MiniF2F.Valid.induction_seq_mul2pnp1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( u : ( ℕ → ℕ ) ) , ∀ ( _ : ( ( u 0 ) = 0 ) ) , ∀ ( _ : ( ∀ n_1 : ℕ , ( ( u ( n_1 + 1 ) ) = ( ( 2 * ( u n_1 ) ) + ( n_1 + 1 ) ) ) ) ) , ( ( u n ) = ( IRStatement.natSub ( 2 ^ ( n + 1 ) ) ( n + 2 ) ) )
```

### induction_sum2kp1npqsqm1 · `MiniF2F.Valid.induction_sum2kp1npqsqm1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ( ( ( ∑ k ∈ ( Finset.range n ) , ( ( 2 * k ) + 3 ) ) : ℤ ) = ( ( ( ( n + 1 ) ^ 2 ) - 1 ) : ℤ ) )
```

### induction_sum_1oktkp1 · `MiniF2F.Valid.induction_sum_1oktkp1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ( ( ( ∑ k ∈ ( Finset.range n ) , ( 1 / ( ( ( k : ℝ ) + 1 ) * ( ( k : ℝ ) + 2 ) ) ) ) : ℝ ) = ( ( n / ( n + 1 ) ) : ℝ ) )
```

### induction_sum_odd · `MiniF2F.Valid.induction_sum_odd`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ( ( ∑ k ∈ ( Finset.range n ) , ( ( 2 * k ) + 1 ) ) = ( n ^ 2 ) )
```

### numbertheory_2dvd4expn · `MiniF2F.Valid.numbertheory_2dvd4expn`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≠ 0 ) ) , ( 2 ∣ ( 4 ^ n ) )
```

### numbertheory_aneqprodakp4_anmsqrtanp1eq2 · `MiniF2F.Valid.numbertheory_aneqprodakp4_anmsqrtanp1eq2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( a 0 ) = 1 ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( a ( n + 1 ) ) = ( ( ∏ k ∈ ( Finset.range ( n + 1 ) ) , ( a k ) ) + 4 ) ) ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 1 ) ) , ( ( ( a n ) - ( Real.sqrt ( a ( n + 1 ) ) ) ) = 2 )
```

### numbertheory_nckeqnm1ckpnm1ckm1 · `MiniF2F.Valid.numbertheory_nckeqnm1ckpnm1ckm1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n k : ℕ ) , ∀ ( _ : ( ( n > 0 ) ∧ ( k > 0 ) ) ) , ∀ ( _ : ( k ≤ n ) ) , ( ( Nat.choose n k ) = ( ( Nat.choose ( IRStatement.natSub n 1 ) k ) + ( Nat.choose ( IRStatement.natSub n 1 ) ( IRStatement.natSub k 1 ) ) ) )
```

### numbertheory_prmdvsneqnsqmodpeq0 · `MiniF2F.Valid.numbertheory_prmdvsneqnsqmodpeq0`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℤ ) , ∀ ( p : ℕ ) , ∀ ( _ : ( Nat.Prime p ) ) , ( ( ( p : ℤ ) ∣ n ) ↔ ( ( ( n ^ 2 ) % ( p : ℤ ) ) = 0 ) )
```

### numbertheory_sqmod3in01d · `MiniF2F.Valid.numbertheory_sqmod3in01d`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℤ ) , ( ( ( ( a ^ 2 ) % 3 ) = 0 ) ∨ ( ( ( a ^ 2 ) % 3 ) = 1 ) )
```

### numbertheory_sqmod4in01d · `MiniF2F.Valid.numbertheory_sqmod4in01d`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℤ ) , ( ( ( ( a ^ 2 ) % 4 ) = 0 ) ∨ ( ( ( a ^ 2 ) % 4 ) = 1 ) )
```

### numbertheory_sumkmulnckeqnmul2pownm1 · `MiniF2F.Valid.numbertheory_sumkmulnckeqnmul2pownm1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ( ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) n , ( k * ( Nat.choose n k ) ) ) = ( n * ( 2 ^ ( IRStatement.natSub n 1 ) ) ) )
```

### numbertheory_xsqpysqintdenomeq · `MiniF2F.Valid.numbertheory_xsqpysqintdenomeq`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℚ ) , ∀ ( _ : ( ( Rat.den ( ( x ^ 2 ) + ( y ^ 2 ) ) ) = 1 ) ) , ( ( Rat.den x ) = ( Rat.den y ) )
```

Grammar regression for ValidCustom: 3370/3370 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.
