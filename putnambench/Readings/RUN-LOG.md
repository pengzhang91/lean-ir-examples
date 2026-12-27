# Check log

Written by `reader.py` from the saved pages; do not edit.

- Decade1960A: 44/44 readings checked; 48134/48134 random trees recovered
- Decade1960B: 44/45 readings checked; 1 without a reading; 4395/4395 random trees recovered
- Decade1970A: 50/50 readings checked; 4998/4998 random trees recovered
- Decade1970B: 48/50 readings checked; 2 without a reading; 4795/4795 random trees recovered
- Decade1980A: 46/47 readings checked; 1 without a reading; 4595/4595 random trees recovered
- Decade1980B: 50/50 readings checked; 4994/4994 random trees recovered
- Decade1990A: 51/52 readings checked; 1 without a reading; 5089/5089 random trees recovered
- Decade1990B: 50/51 readings checked; 1 without a reading; 4991/4991 random trees recovered
- Decade2000A: 47/48 readings checked; 1 without a reading; 4691/4691 random trees recovered
- Decade2000B: 55/55 readings checked; 5494/5494 random trees recovered
- Decade2010A: 54/55 readings checked; 1 without a reading; 5395/5395 random trees recovered
- Decade2010B: 56/56 readings checked; 5594/5594 random trees recovered
- Decade2020A: 32/32 readings checked; 3193/3193 random trees recovered
- Decade2020B: 29/31 readings checked; 2 without a reading; 2897/2897 random trees recovered

Lean environment (Lean's version, the packages and every compiled file): `3a20380f259e0763b48aa68d6837f5a05f08986c59fe2f870ea89697d357f429`

## Decade1960A

SHA-256 of the checked page: `1bd87400cea8500b3e27b68d43ade56289d2e4f3d8bad0de2256da7e889ff946`
SHA-256 of the Lean files that declare its statements: `1fcefa5d2889f76b91e29139deea996a8f0a55d1b3e0d410117ad628057de920`

### `putnam_1962_a1` · `PutnamBench.putnam_1962_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Set ( ℝ × ℝ ) ) ) , ∀ ( _ : ( Set.ncard S = 5 ) ) , ∀ ( _ : ( ∀ ( s : Set _ ) , ( s ⊆ S ) → ( ∀ ( _ : ( Set.ncard s = 3 ) ) , ( ¬ ( Collinear ℝ s ) ) ) ) ) , ( ∃ ( T : Set _ ) , ( T ⊆ S ) ∧ ( ( ( Set.ncard T = 4 ) ) ∧ ( ( ¬ ( ∃ t ∈ T , ( t ∈ ( convexHull ℝ ( T \ ( { t } ) ) ) ) ) ) ) ) )
```

### `putnam_1962_a2` · `PutnamBench.putnam_1962_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( ∀ ( s : ( Set ℝ ) ) ( f : ( ℝ → ℝ ) ) , Prop ) ) , ∀ ( _ : ∀ ( s : ( Set ℝ ) ) ( f : ( ℝ → ℝ ) ) , ( ( P s f ) ↔ ( ( 0 ≤ f ) ∧ ( ∀ x ∈ s , ( ( Calculus.averageOver ( Set.Ico ( 0 : ℝ ) x ) ( fun t => ( f t ) ) ) = ( Real.sqrt ( ( f 0 ) * ( f x ) ) ) ) ) ) ) ) , ( ∀ ( f : ( ℝ → ℝ ) ) , ( ∀ ( _ : ( P ( Set.Ioi ( 0 : ℝ ) ) f ) ) , ( ∃ g ∈ PutnamBench.putnam_1962_a2_solution , ( Set.EqOn f g ( Set.Ici ( 0 : ℝ ) ) ) ) ) ∧ ( ∀ ( e : ℝ ) , ∀ ( _ : ( e > 0 ) ) , ∀ ( _ : ( P ( Set.Ioo 0 e ) f ) ) , ( ∃ g ∈ PutnamBench.putnam_1962_a2_solution , ( Set.EqOn f g ( Set.Ico ( 0 : ℝ ) e ) ) ) ) ) ∧ ( ∀ f ∈ PutnamBench.putnam_1962_a2_solution , ( ( P ( Set.Ioi ( 0 : ℝ ) ) f ) ) ∨ ( ( ∃ e : ℝ , ( ( e > 0 ) ∧ ( P ( Set.Ioo 0 e ) f ) ) ) ) )
```

### `putnam_1962_a3` · `PutnamBench.putnam_1962_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A B C A' B' C' P Q R : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∀ ( k : ℝ ) , ∀ ( _ : ( k > 0 ) ) , ∀ ( _ : ( ¬ ( Collinear ℝ { A , B , C } ) ) ) , ∀ ( _ : ( ( A' ∈ ( segment ℝ B C ) ) ∧ ( ( ( Dist.dist C A' ) / ( Dist.dist A' B ) ) = k ) ) ) , ∀ ( _ : ( ( B' ∈ ( segment ℝ C A ) ) ∧ ( ( ( Dist.dist A B' ) / ( Dist.dist B' C ) ) = k ) ) ) , ∀ ( _ : ( ( C' ∈ ( segment ℝ A B ) ) ∧ ( ( ( Dist.dist B C' ) / ( Dist.dist C' A ) ) = k ) ) ) , ∀ ( _ : ( ( P ∈ ( segment ℝ B B' ) ) ∧ ( P ∈ ( segment ℝ C C' ) ) ) ) , ∀ ( _ : ( ( Q ∈ ( segment ℝ C C' ) ) ∧ ( Q ∈ ( segment ℝ A A' ) ) ) ) , ∀ ( _ : ( ( R ∈ ( segment ℝ A A' ) ) ∧ ( R ∈ ( segment ℝ B B' ) ) ) ) , ( ( ( Calculus.area ( convexHull ℝ { P , Q , R } ) ) / ( Calculus.area ( convexHull ℝ { A , B , C } ) ) ) = ( ( ( k - 1 ) ^ 2 ) / ( ( ( k ^ 2 ) + k ) + 1 ) ) )
```

### `putnam_1962_a4` · `PutnamBench.putnam_1962_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( a b : ℝ ) , ∀ ( _ : ( ( Differentiable ℝ f ) ∧ ( Differentiable ℝ ( deriv ( f : ℝ → _ ) ) ) ) ) , ∀ ( _ : ( ∀ x ∈ ( Set.Icc ( a : ℝ ) b ) , ( ( abs ( f x ) ) ≤ 1 ) ) ) , ∀ ( _ : ( ∀ x ∈ ( Set.Icc ( a : ℝ ) b ) , ( ( abs ( ( iteratedDeriv 2 ( f : ℝ → _ ) ) x ) ) ≤ 1 ) ) ) , ∀ ( _ : ( ( b - a ) ≥ 2 ) ) , ∀ x ∈ ( Set.Icc ( a : ℝ ) b ) , ( ( abs ( ( iteratedDeriv 1 ( f : ℝ → _ ) ) x ) ) ≤ 2 )
```

### `putnam_1962_a5` · `PutnamBench.putnam_1962_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 2 ) ) , ( ( PutnamBench.putnam_1962_a5_solution n ) = ( ∑ k ∈ Finset.Icc 1 n , ( ( Nat.choose n k ) * ( k ^ 2 ) ) ) )
```

### `putnam_1962_a6` · `PutnamBench.putnam_1962_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Set ℚ ) ) , ∀ ( _ : ( ∀ a ∈ S , ∀ b ∈ S , ( ( a + b ) ∈ S ) ) ) , ∀ ( _ : ( ∀ a ∈ S , ∀ b ∈ S , ( ( a * b ) ∈ S ) ) ) , ∀ ( _ : ( ∀ r : ℚ , ( ( ( r ∈ S ) ∨ ( ( ( - r ) ∈ S ) ∨ ( r = 0 ) ) ) ∧ ( ( ¬ ( ( ( r ∈ S ) ∧ ( ( - r ) ∈ S ) ) ) ) ∧ ( ( ¬ ( ( ( r ∈ S ) ∧ ( r = 0 ) ) ) ) ∧ ( ¬ ( ( ( ( - r ) ∈ S ) ∧ ( r = 0 ) ) ) ) ) ) ) ) ) , ( S = { r : ℚ | ( r > 0 ) } )
```

### `putnam_1963_a2` · `PutnamBench.putnam_1963_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( f n ) > 0 ) ) ) , ∀ ( _ : ( _root_.StrictMonoOn f { k : ℕ | ( k ≥ 1 ) } ) ) , ∀ ( _ : ( ( f 2 ) = 2 ) ) , ∀ ( _ : ( ∀ ( m n : ℕ ) , ( ∀ ( _ : ( m > 0 ) ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( _ : ( _root_.IsRelPrime m n ) ) , ( ( f ( m * n ) ) = ( ( f m ) * ( f n ) ) ) ) ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ( ( f n ) = n )
```

### `putnam_1963_a3` · `PutnamBench.putnam_1963_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( ℕ → ( ( ℝ → ℝ ) → ℝ → ℝ ) ) ) , ∀ ( _ : ( ( ( P 0 ) = _root_.id ) ∧ ( ∀ i : ℕ , ( ∀ y : ( ℝ → ℝ ) , ( ( P ( i + 1 ) y ) = ( P i ( fun x => ( ( x * ( ( deriv ( y : ℝ → _ ) ) x ) ) - ( i * ( y x ) ) ) ) ) ) ) ) ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ∀ ( f y : ( ℝ → ℝ ) ) , ∀ ( _ : ( _root_.ContinuousOn f ( Set.Ici ( 1 : ℝ ) ) ) ) , ∀ ( _ : ( _root_.ContDiffOn ℝ n y ( Set.Ici ( 1 : ℝ ) ) ) ) , ∀ ( _ : ( _root_.ContDiffAt ℝ n y 1 ) ) , ( ( ( ∀ ( i : ℕ ) , i < n → ( ( Nat.iterate _root_.deriv i y 1 ) = 0 ) ) ) ∧ ( ( Set.EqOn ( P n y ) f ( Set.Ici ( 1 : ℝ ) ) ) ) ) ↔ ( ∀ ( x : ℝ ) , ∀ ( _ : ( x ≥ 1 ) ) , ( ( y x ) = ( intervalIntegral ( fun ( t : ℝ ) => ( PutnamBench.putnam_1963_a3_solution f n x t ) ) 1 x MeasureTheory.volume ) ) )
```

### `putnam_1963_a4` · `PutnamBench.putnam_1963_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( T : ( ( ℕ → ℝ ) → ( ℕ → ℝ ) ) ) , ∀ ( _ : ( ∀ a : ( ℕ → ℝ ) , ( ∀ n : ℕ , ( ( T a n ) = ( n * ( ( ( 1 + ( a ( n + 1 ) ) ) / ( a n ) ) - 1 ) ) ) ) ) ) , ∀ ( P : ( ∀ ( a : ( ℕ → ℝ ) ) ( C : ℝ ) , Prop ) ) , ∀ ( _ : ∀ ( a : ( ℕ → ℝ ) ) ( C : ℝ ) , ( ( P a C ) ↔ ( ( C ≤ ( Filter.limsup ( T a ) Filter.atTop ) ) ∨ ( ¬ ( _root_.BddAbove ( Set.range ( T a ) ) ) ) ) ) ) , ( ∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( 0 < ( a n ) ) ) ) , ( P a 1 ) ) ∧ ( ∀ ( C : ℝ ) , ∀ ( _ : ( C > 1 ) ) , ( ∃ a : ( ℕ → ℝ ) , ( ( ∀ n : ℕ , ( 0 < ( a n ) ) ) ) ∧ ( ( ¬ ( P a C ) ) ) ) )
```

### `putnam_1963_a6` · `PutnamBench.putnam_1963_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( F1 F2 U V A B C D P Q : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∀ ( r : ℝ ) , ∀ ( E : _ ) , ∀ ( _ : E = { H : ( EuclideanSpace ℝ ( Fin 2 ) ) | ( ( ( Dist.dist F1 H ) + ( Dist.dist F2 H ) ) = r ) } ) , ∀ ( M : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∀ ( _ : @Eq ( EuclideanSpace ℝ ( Fin 2 ) ) M ( ( midpoint ℝ U V ) ) ) , ∀ ( _ : ( r > ( Dist.dist F1 F2 ) ) ) , ∀ ( _ : ( ( U ∈ E ) ∧ ( V ∈ E ) ∧ ( U ≠ V ) ) ) , ∀ ( _ : ( ( A ∈ E ) ∧ ( B ∈ E ) ∧ ( A ≠ B ) ) ) , ∀ ( _ : ( ( C ∈ E ) ∧ ( D ∈ E ) ∧ ( C ≠ D ) ) ) , ∀ ( _ : ( A ≠ C ) ) , ∀ ( _ : ( B ≠ D ) ) , ∀ ( _ : ( ( ( segment ℝ A B ) ≠ ( segment ℝ U V ) ) ∧ ( ( ( segment ℝ C D ) ≠ ( segment ℝ U V ) ) ∧ ( ( segment ℝ A B ) ≠ ( segment ℝ C D ) ) ) ) ) , ∀ ( _ : ( ( M ∈ ( segment ℝ A B ) ) ∧ ( M ∈ ( segment ℝ C D ) ) ) ) , ∀ ( _ : ( ( Collinear ℝ { P , A , C } ) ∧ ( Collinear ℝ { P , U , V } ) ) ) , ∀ ( _ : ( ( Collinear ℝ { Q , B , D } ) ∧ ( Collinear ℝ { Q , U , V } ) ) ) , ( M = ( midpoint ℝ P Q ) )
```

### `putnam_1964_a1` · `PutnamBench.putnam_1964_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A : ( Finset ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ∀ ( _ : ( ( Finset.card A ) = 6 ) ) , ∀ ( dists : _ ) , ∀ ( _ : dists = { d : ℝ | ( ∃ a b : ( EuclideanSpace ℝ ( Fin 2 ) ) , ( ( a ∈ A ) ∧ ( b ∈ A ) ∧ ( ( a ≠ b ) ∧ ( d = ( Dist.dist a b ) ) ) ) ) } ) , ( ( ( SupSet.sSup dists ) / ( InfSet.sInf dists ) ) ≥ ( Real.sqrt 3 ) )
```

### `putnam_1964_a2` · `PutnamBench.putnam_1964_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( α : ℝ ) , ( ( PutnamBench.putnam_1964_a2_solution α ) = { f : ( ℝ → ℝ ) | ( ( ∀ x ∈ ( Set.Icc ( 0 : ℝ ) 1 ) , ( ( f x ) > 0 ) ) ∧ ( ( _root_.ContinuousOn f ( Set.Icc ( 0 : ℝ ) 1 ) ) ∧ ( ( ( intervalIntegral ( fun ( x : ℝ ) => ( f x ) ) 0 1 MeasureTheory.volume ) = 1 ) ∧ ( ( ( intervalIntegral ( fun ( x : ℝ ) => ( x * ( f x ) ) ) 0 1 MeasureTheory.volume ) = α ) ∧ ( ( intervalIntegral ( fun ( x : ℝ ) => ( ( x ^ 2 ) * ( f x ) ) ) 0 1 MeasureTheory.volume ) = ( α ^ 2 ) ) ) ) ) ) } )
```

### `putnam_1964_a3` · `PutnamBench.putnam_1964_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ( ℕ → ℝ ) ) , ∀ ( a b : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( Set.range x ⊆ ( Set.Ioo 0 1 ) ) ∧ ( ( Set.Ioo 0 1 ) ⊆ ( _root_.closure ( Set.range x ) ) ) ) ) , ∀ ( _ : ( Function.Injective x ) ) , ∀ ( _ : ( a = ( fun ( n : ℕ ) => ( ( x n ) - ( SupSet.sSup ( ( { 0 } ) ∪ { p : ℝ | ( ( p < ( x n ) ) ∧ ( ∃ ( i : ℕ ) , i < n ∧ ( p = ( x i ) ) ) ) } ) ) ) ) ) ) , ∀ ( _ : ( b = ( fun ( n : ℕ ) => ( ( InfSet.sInf ( ( { 1 } ) ∪ { p : ℝ | ( ( p > ( x n ) ) ∧ ( ∃ ( i : ℕ ) , i < n ∧ ( p = ( x i ) ) ) ) } ) ) - ( x n ) ) ) ) ) , ( ( ∑' ( n : ℕ ) , ( ( ( ( a n ) * ( b n ) ) * ( ( a n ) + ( b n ) ) ) : ℝ ) ) = ( 1 / 3 ) )
```

### `putnam_1964_a4` · `PutnamBench.putnam_1964_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( u : ( ℕ → ℤ ) ) , ∀ ( _ : ( ∃ B T : ℤ , ( ∀ n : ℕ , ( ( B ≤ ( u n ) ) ∧ ( ( u n ) ≤ T ) ) ) ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 4 ≤ n → ( ( ( ( u n ) : ℝ ) = ( ( ( ( ( u ( IRStatement.natSub n 1 ) ) + ( u ( IRStatement.natSub n 2 ) ) ) + ( ( u ( IRStatement.natSub n 3 ) ) * ( u ( IRStatement.natSub n 4 ) ) ) ) / ( ( ( ( u ( IRStatement.natSub n 1 ) ) * ( u ( IRStatement.natSub n 2 ) ) ) + ( u ( IRStatement.natSub n 3 ) ) ) + ( u ( IRStatement.natSub n 4 ) ) ) ) : ℝ ) ) ∧ ( ( ( ( ( u ( IRStatement.natSub n 1 ) ) * ( u ( IRStatement.natSub n 2 ) ) ) + ( u ( IRStatement.natSub n 3 ) ) ) + ( u ( IRStatement.natSub n 4 ) ) ) ≠ 0 ) ) ) ) , ( ∃ N c : ℕ , ( ( c > 0 ) ) ∧ ( ∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ N ) ) , ( ( u ( n + c ) ) = ( u n ) ) ) )
```

### `putnam_1964_a5` · `PutnamBench.putnam_1964_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( pa : ( ∀ ( a : ( ℕ → ℝ ) ) , Prop ) ) , ∀ ( _ : ∀ ( a : ( ℕ → ℝ ) ) , ( ( pa a ) ↔ ( ( ∀ n : ℕ , ( ( a n ) > 0 ) ) ∧ ( ∃ L : ℝ , ( Filter.Tendsto ( fun ( N : ℕ ) => ( ( ∑ n ∈ Finset.range N , ( 1 / ( a n ) ) ) : ℝ ) ) Filter.atTop ( nhds L ) ) ) ) ) ) , depends_only% [ pa ] ( ∃ k : ℝ , ∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : ( pa a ) ) , ( ( ∑' ( n : ℕ ) , ( ( ( n + 1 ) / ( ∑ i ∈ Finset.range ( n + 1 ) , ( a i ) ) ) : ℝ ) ) ≤ ( k * ( ∑' ( n : ℕ ) , ( ( 1 / ( a n ) ) : ℝ ) ) ) ) )
```

### `putnam_1964_a6` · `PutnamBench.putnam_1964_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℝ ) ) , ∀ ( pairs : _ ) , ∀ ( _ : pairs = { ( a , b ) : ( ℝ × ℝ ) | ( ( a ∈ S ) ∧ ( b ∈ S ) ∧ ( a < b ) ) } ) , ∀ ( distance : ( ( ℝ × ℝ ) → ℝ ) ) , ∀ ( _ : @Eq ( ( ℝ × ℝ ) → ℝ ) distance ( fun p => ( match p with | ( a , b ) => ( b - a ) ) ) ) , ∀ ( _ : ( ∀ p ∈ pairs , ( ∀ ( _ : ( ∃ m ∈ pairs , ( ( distance m ) > ( distance p ) ) ) ) , ( ∃ q ∈ pairs , ( ( q ≠ p ) ∧ ( ( distance p ) = ( distance q ) ) ) ) ) ) ) , ∀ ( p q : ( ↥ pairs ) ) , ∀ ( _ : ( q ≠ p ) ) , ( ∃ r : ℚ , ( ( ( distance p ) / ( distance q ) ) = r ) )
```

### `putnam_1965_a1` · `PutnamBench.putnam_1965_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A B C P Q : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , let K := ( EuclideanGeometry.angle C A B ) ; ∀ ( _ : ( ¬ ( Collinear ℝ { A , B , C } ) ) ) , ∀ ( _ : ( ( K < ( EuclideanGeometry.angle B C A ) ) ∧ ( ( EuclideanGeometry.angle B C A ) < ( Real.pi / 2 ) ) ∧ ( ( Real.pi / 2 ) < ( EuclideanGeometry.angle A B C ) ) ) ) , ∀ ( _ : ( ( Collinear ℝ { P , B , C } ) ∧ ( ( ( EuclideanGeometry.angle P A B ) = ( ( Real.pi - K ) / 2 ) ) ∧ ( ( Dist.dist A P ) = ( Dist.dist A B ) ) ) ) ) , ∀ ( _ : ( ( Collinear ℝ { Q , C , A } ) ∧ ( ( ( EuclideanGeometry.angle Q B C ) = ( ( Real.pi - ( EuclideanGeometry.angle A B C ) ) / 2 ) ) ∧ ( ( Dist.dist B Q ) = ( Dist.dist A B ) ) ) ) ) , ( K = PutnamBench.putnam_1965_a1_solution )
```

### `putnam_1965_a2` · `PutnamBench.putnam_1965_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ( ( ( ∑ r ∈ Finset.Icc 0 ( IRStatement.natDiv ( IRStatement.natSub n 1 ) 2 ) , ( ( ( ( n - ( 2 * r ) ) * ( Nat.choose n r ) ) / n ) ^ 2 ) ) : ℚ ) = ( ( ( Nat.choose ( IRStatement.natSub ( 2 * n ) 2 ) ( IRStatement.natSub n 1 ) ) / n ) : ℚ ) )
```

### `putnam_1965_a3` · `PutnamBench.putnam_1965_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℝ ) ) , ∀ ( α : ℂ ) , ( ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ∑ k ∈ Finset.Icc 1 n , ( Complex.exp ( Complex.I * ( a k ) ) ) ) / n ) ) Filter.atTop ( nhds α ) ) ↔ ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ∑ k ∈ Finset.Icc 1 ( n ^ 2 ) , ( Complex.exp ( Complex.I * ( a k ) ) ) ) / ( n ^ 2 ) ) ) Filter.atTop ( nhds α ) ) )
```

### `putnam_1965_a4` · `PutnamBench.putnam_1965_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( G : Type u_1 ) ( B : Type u_2 ) , ∀ [ _root_.Fintype G ] , ∀ [ _root_.Nonempty G ] , ∀ [ _root_.Fintype B ] , ∀ [ _root_.Nonempty B ] , ∀ ( dances : ( G → B → Prop ) ) , ∀ ( _ : ( ( ¬ ( ∃ b : B , ( ∀ g : G , ( dances g b ) ) ) ) ∧ ( ∀ g : G , ( ∃ b : B , ( dances g b ) ) ) ) ) , ( ∃ g : G , ∃ h : G , ∃ b : B , ∃ c : B , ( ( dances g b ) ∧ ( ( dances h c ) ∧ ( ( ¬ ( dances h b ) ) ∧ ( ¬ ( dances g c ) ) ) ) ) )
```

### `putnam_1965_a5` · `PutnamBench.putnam_1965_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ( ( Finset.card ( Finset.filter ( fun p => ( ∀ m ∈ ( Finset.Icc 2 n ) , ( ∃ k ∈ ( Finset.Ico 1 m ) , ( ( ( p m ) = ( ( p k ) + 1 ) ) ∨ ( ( p m ) = ( IRStatement.natSub ( p k ) 1 ) ) ) ) ) ) ( _root_.permsOfFinset ( Finset.Icc 1 n ) ) ) ) = ( PutnamBench.putnam_1965_a5_solution n ) )
```

### `putnam_1965_a6` · `PutnamBench.putnam_1965_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( u v m : ℝ ) , ∀ ( _ : ( 0 < u ) ) , ∀ ( _ : ( 0 < v ) ) , ∀ ( _ : ( 1 < m ) ) , ( ( ∃ x : ℝ , ( ( x > 0 ) ) ∧ ( ( ∃ y : ℝ , ( ( y > 0 ) ∧ ( ( ( ( u * x ) + ( v * y ) ) = 1 ) ∧ ( ( ( ( x ^ m ) + ( y ^ m ) ) = 1 ) ∧ ( ( u = ( x ^ ( m - 1 ) ) ) ∧ ( v = ( y ^ ( m - 1 ) ) ) ) ) ) ) ) ) ) ) ↔ ( ( ∃ n : ℝ , ( ( ( ( u ^ n ) + ( v ^ n ) ) = 1 ) ∧ ( ( ( Inv.inv m ) + ( Inv.inv n ) ) = 1 ) ) ) )
```

### `putnam_1966_a1` · `PutnamBench.putnam_1966_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℤ → ℤ ) ) , ∀ ( _ : @Eq ( ℤ → ℤ ) f ( fun n => ( ∑ m ∈ Finset.Icc 0 n , ( if ir_h : ( _root_.Even m ) then ( Calculus.divDown m 2 ) else ( Calculus.divDown ( m - 1 ) 2 ) ) ) ) ) , ∀ ( x y : ℤ ) , ∀ ( _ : ( ( x > 0 ) ∧ ( y > 0 ) ∧ ( x > y ) ) ) , ( ( x * y ) = ( ( f ( x + y ) ) - ( f ( x - y ) ) ) )
```

### `putnam_1966_a2` · `PutnamBench.putnam_1966_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( r : ℝ ) , ∀ ( A B C : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∀ ( _ : ( ¬ ( Collinear ℝ { A , B , C } ) ) ) , ∀ ( a b c p : ℝ ) , ∀ ( _ : ( a = ( Dist.dist B C ) ) ) , ∀ ( _ : ( b = ( Dist.dist C A ) ) ) , ∀ ( _ : ( c = ( Dist.dist A B ) ) ) , ∀ ( _ : ( p = ( ( ( ( Dist.dist B C ) + ( Dist.dist C A ) ) + ( Dist.dist A B ) ) / 2 ) ) ) , ∀ ( _ : ( ∃ I : ( EuclideanSpace ℝ ( Fin 2 ) ) , ( ( ExistsUnique ( fun ( P : ( EuclideanSpace ℝ ( Fin 2 ) ) ) => ( ( ( Dist.dist I P ) = r ) ∧ ( Collinear ℝ { P , B , C } ) ) ) ) ∧ ( ( ExistsUnique ( fun ( Q : ( EuclideanSpace ℝ ( Fin 2 ) ) ) => ( ( ( Dist.dist I Q ) = r ) ∧ ( Collinear ℝ { Q , C , A } ) ) ) ) ∧ ( ( ExistsUnique ( fun ( R : ( EuclideanSpace ℝ ( Fin 2 ) ) ) => ( ( ( Dist.dist I R ) = r ) ∧ ( Collinear ℝ { R , A , B } ) ) ) ) ∧ ( ∀ Z : ( EuclideanSpace ℝ ( Fin 2 ) ) , ( ∀ ( _ : ( ( Dist.dist I Z ) ≤ r ) ) , ( Z ∈ ( convexHull ℝ { A , B , C } ) ) ) ) ) ) ) ) ) , ( ( ( ( 1 / ( ( p - a ) ^ 2 ) ) + ( 1 / ( ( p - b ) ^ 2 ) ) ) + ( 1 / ( ( p - c ) ^ 2 ) ) ) ≥ ( 1 / ( r ^ 2 ) ) )
```

### `putnam_1966_a3` · `PutnamBench.putnam_1966_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( 0 < ( x 1 ) ) ∧ ( ( x 1 ) < 1 ) ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 1 ≤ n → ( ( x ( n + 1 ) ) = ( ( x n ) * ( 1 - ( x n ) ) ) ) ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( n * ( x n ) ) : ℝ ) ) Filter.atTop ( nhds 1 ) )
```

### `putnam_1966_a5` · `PutnamBench.putnam_1966_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( C : _ ) , ∀ ( _ : C = { f : ( ℝ → ℝ ) | ( _root_.Continuous f ) } ) , ∀ ( T : ( ( ℝ → ℝ ) → ( ℝ → ℝ ) ) ) , ∀ ( _ : ( ∀ f ∈ C , ( ( T f ) ∈ C ) ) ) , ∀ ( _ : ( ∀ ( a b : ℝ ) , ( ∀ f ∈ C , ∀ g ∈ C , ( ( T ( ( ( fun _ => a ) * f ) + ( ( fun _ => b ) * g ) ) ) = ( ( ( fun _ => a ) * ( T f ) ) + ( ( fun _ => b ) * ( T g ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ ( r s : ℝ ) , ( ∀ ( _ : ( r ≤ s ) ) , ( ∀ f ∈ C , ∀ g ∈ C , ( ∀ ( _ : ( ∀ x ∈ ( Set.Icc ( r : ℝ ) s ) , ( ( f x ) = ( g x ) ) ) ) , ( ∀ x ∈ ( Set.Icc ( r : ℝ ) s ) , ( ( T f x ) = ( T g x ) ) ) ) ) ) ) ) , ( ∃ f : ( ℝ → ℝ ) , ( ( f ∈ C ) ) ∧ ( ( ∀ g ∈ C , ( ( T g ) = ( f * g ) ) ) ) )
```

### `putnam_1966_a6` · `PutnamBench.putnam_1966_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ( ℕ → ℝ ) ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 1 ≤ n → ( ( ( a n n ) = n ) ∧ ( ∀ ( m : ℕ ) , 1 ≤ m → ( ∀ ( _ : ( m < n ) ) , ( ( a n m ) = ( m * ( Real.sqrt ( 1 + ( a n ( m + 1 ) ) ) ) ) ) ) ) ) ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( a n 1 ) : ℝ ) ) Filter.atTop ( nhds 3 ) )
```

### `putnam_1967_a1` · `PutnamBench.putnam_1967_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( a : ( ( ↥ ( Calculus.numbersFrom 1 n ) ) → ℝ ) ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : @Eq ( ℝ → ℝ ) f ( fun x => ( ∑ ( i : ↥ ( Set.Icc 1 n ) ) , ( ( a i ) * ( Real.sin ( i * x ) ) ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( abs ( f x ) ) ≤ ( abs ( Real.sin x ) ) ) ) ) , ( ( abs ( ∑ ( i : ↥ ( Set.Icc 1 n ) ) , ( i * ( a i ) ) ) ) ≤ 1 )
```

### `putnam_1967_a2` · `PutnamBench.putnam_1967_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( ℕ → ℤ ) ) , ∀ ( _ : ( ( S 0 ) = 1 ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 1 ≤ n → ( ( S n ) = ( Set.ncard { A : ( Matrix ( Fin n ) ( Fin n ) ℕ ) | ( ( ∀ ( i j : ( Fin n ) ) , ( ( A i j ) = ( A j i ) ) ) ∧ ( ∀ j : ( Fin n ) , ( ( ∑ ( i : Fin n ) , ( A i j ) ) = 1 ) ) ) } ) ) ) ) , ( ∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 1 ) ) , ( ( S ( n + 1 ) ) = ( ( S n ) + ( n * ( S ( IRStatement.natSub n 1 ) ) ) ) ) ) ∧ ( ( ∀ x : ℝ , ( ( ∑' ( n : ℕ ) , ( ( ( S n ) * ( ( x ^ n ) / ( Nat.factorial n ) ) ) : ℝ ) ) = ( Real.exp ( x + ( ( x ^ 2 ) / 2 ) ) ) ) ) )
```

### `putnam_1967_a3` · `PutnamBench.putnam_1967_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { a : ℤ | ( ∃ P : ( Polynomial ℤ ) , ( ( ( Polynomial.degree P ) = 2 ) ∧ ( ( ∃ z1 z2 : ( ↥ ( Set.Ioo ( 0 : ℝ ) 1 ) ) , ( ( z1 ≠ z2 ) ∧ ( ( ( P ( z1 : ℝ ) ) = 0 ) ∧ ( ( P ( z2 : ℝ ) ) = 0 ) ) ) ) ∧ ( ( ( Polynomial.coeff P 2 ) = a ) ∧ ( a > 0 ) ) ) ) ) } PutnamBench.putnam_1967_a3_solution )
```

### `putnam_1967_a4` · `PutnamBench.putnam_1967_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( «λ» : ℝ ) , ∀ ( _ : ( «λ» > ( 1 / 2 ) ) ) , ( ¬ ( ∃ u : ( ℝ → ℝ ) , ( ( MeasureTheory.IntegrableOn u ( Set.Icc ( 0 : ℝ ) 1 ) MeasureTheory.MeasureSpace.volume ) ∧ ( ∀ x ∈ ( Set.Icc ( 0 : ℝ ) 1 ) , ( ( u x ) = ( 1 + ( «λ» * ( Calculus.integralOver ( Set.Ioo ( x : ℝ ) 1 ) ( fun y => ( ( u y ) * ( u ( y - x ) ) ) ) ) ) ) ) ) ) ) )
```

### `putnam_1967_a5` · `PutnamBench.putnam_1967_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( R : ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ∀ ( _ : ( ( Convex ℝ R ) ∧ ( ( Calculus.area R ) > ( Real.pi / 4 ) ) ) ) , ( ∃ P : ( EuclideanSpace ℝ ( Fin 2 ) ) , ( ( P ∈ R ) ) ∧ ( ( ∃ Q ∈ R , ( ( Dist.dist P Q ) = 1 ) ) ) )
```

### `putnam_1967_a6` · `PutnamBench.putnam_1967_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( abneq0 : ( ∀ ( a b : ( ( Fin ( 3 + 1 ) ) → ℝ ) ) , Prop ) ) , ∀ ( _ : abneq0 = ( fun ( a b : ( ( Fin ( 3 + 1 ) ) → ℝ ) ) => ( ( ( ( a 0 ) * ( b 1 ) ) - ( ( a 1 ) * ( b 0 ) ) ) ≠ 0 ) ) ) , ∀ ( numtuples : ( ( ( Fin ( 3 + 1 ) ) → ℝ ) → ( ( Fin ( 3 + 1 ) ) → ℝ ) → ℕ ) ) , ∀ ( _ : ( ∀ ( a b : ( ( Fin ( 3 + 1 ) ) → ℝ ) ) , ( ( numtuples a b ) = ( Set.encard { s : ( ( Fin ( 3 + 1 ) ) → ℝ ) | ( ∃ x : ( ( Fin ( 3 + 1 ) ) → ℝ ) , ( ( ∀ i : ( Fin ( 3 + 1 ) ) , ( ( x i ) ≠ 0 ) ) ∧ ( ( ( ∑ ( i : Fin 4 ) , ( ( a i ) * ( x i ) ) ) = 0 ) ∧ ( ( ( ∑ ( i : Fin 4 ) , ( ( b i ) * ( x i ) ) ) = 0 ) ∧ ( ∀ i : ( Fin ( 3 + 1 ) ) , ( ( s i ) = ( Real.sign ( x i ) ) ) ) ) ) ) ) } ) ) ) ) , ( ( ∃ a b : ( ( Fin ( 3 + 1 ) ) → ℝ ) , ( ( abneq0 a b ) ∧ ( ( numtuples a b ) = PutnamBench.putnam_1967_a6_solution ) ) ) ) ∧ ( ∀ ( a b : ( ( Fin ( 3 + 1 ) ) → ℝ ) ) , ∀ ( _ : ( abneq0 a b ) ) , ( ( numtuples a b ) ≤ PutnamBench.putnam_1967_a6_solution ) )
```

### `putnam_1968_a1` · `PutnamBench.putnam_1968_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( 22 / 7 ) - Real.pi ) = ( intervalIntegral ( fun ( x : ℝ ) => ( ( ( x ^ 4 ) * ( ( 1 - x ) ^ 4 ) ) / ( 1 + ( x ^ 2 ) ) ) ) 0 1 MeasureTheory.volume ) )
```

### `putnam_1968_a2` · `PutnamBench.putnam_1968_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c d e f : ℤ ) , ∀ ( ε : ℝ ) , ∀ ( _ : ( ( a * d ) ≠ ( b * c ) ) ) , ∀ ( _ : ( ε > 0 ) ) , ( ∃ r s : ℚ , ( ( ( 0 < ( abs ( ( ( ( r : ℝ ) * a ) + ( s * b ) ) - e ) ) ) ∧ ( ( abs ( ( ( ( r : ℝ ) * a ) + ( s * b ) ) - e ) ) < ε ) ) ) ∧ ( ( ( 0 < ( abs ( ( ( ( r : ℝ ) * c ) + ( s * d ) ) - f ) ) ) ∧ ( ( abs ( ( ( ( r : ℝ ) * c ) + ( s * d ) ) - f ) ) < ε ) ) ) )
```

### `putnam_1968_a3` · `PutnamBench.putnam_1968_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( α : Type _ ) [ _root_.Finite α ] , ( ∃ n : ℕ , ∃ s : ( ( Fin ( 2 ^ n ) ) → ( Set α ) ) , ( ( ( s 0 ) = ∅ ) ) ∧ ( ( ( ∀ t : ( Set α ) , ( ExistsUnique ( fun ( i : ( Fin ( 2 ^ n ) ) ) => ( ( s i ) = t ) ) ) ) ) ∧ ( ∀ ( i : ( Fin ( 2 ^ n ) ) ) , ∀ ( _ : ( ( ( i : ℕ ) + 1 ) < ( 2 ^ n ) ) ) , ( ( Set.ncard ( _root_.symmDiff ( s i ) ( s ( Calculus.addMod ( i : Fin ( 2 ^ n ) ) 1 ) ) ) ) = 1 ) ) ) )
```

### `putnam_1968_a4` · `PutnamBench.putnam_1968_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( S : ( ( Fin n ) → ( EuclideanSpace ℝ ( Fin 3 ) ) ) ) , ∀ ( _ : ( ∀ i : ( Fin n ) , ( ( Dist.dist 0 ( S i ) ) = 1 ) ) ) , ( ( ∑ ( i : Fin n ) , ( ∑ ( j : Fin n ) , ( if ir_h : ( i < j ) then ( ( Dist.dist ( S i ) ( S j ) ) ^ 2 ) else 0 ) ) ) ≤ ( n ^ 2 ) )
```

### `putnam_1968_a5` · `PutnamBench.putnam_1968_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( V : _ ) , ∀ ( _ : V = { P : ( Polynomial ℝ ) | ( ( ( Polynomial.degree P ) = 2 ) ∧ ( ∀ x ∈ ( Set.Icc ( 0 : ℝ ) 1 ) , ( ( abs ( P x ) ) ≤ 1 ) ) ) } ) , ( ( SupSet.sSup { r : ℝ | ( ∃ P ∈ V , ( ( abs ( Polynomial.eval 0 ( Polynomial.derivative P ) ) ) = r ) ) } ) = PutnamBench.putnam_1968_a5_solution )
```

### `putnam_1968_a6` · `PutnamBench.putnam_1968_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { P : ( Polynomial ℂ ) | ( ( ( Polynomial.natDegree P ) ≥ 1 ) ∧ ( ( ∀ ( k : ℕ ) , ( ( 0 ≤ k ) ∧ ( k ≤ ( Polynomial.natDegree P ) ) ) → ( ( ( Polynomial.coeff P k ) = 1 ) ∨ ( ( Polynomial.coeff P k ) = ( - 1 ) ) ) ) ∧ ( ∀ z : ℂ , ( ∀ ( _ : ( ( P z ) = 0 ) ) , ( ∃ r : ℝ , ( r = z ) ) ) ) ) ) } = PutnamBench.putnam_1968_a6_solution )
```

### `putnam_1969_a1` · `PutnamBench.putnam_1969_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { s : ( Set ℝ ) | ( ∃ f : ( MvPolynomial ( Fin 2 ) ℝ ) , ( { z : ℝ | ( ∃ x : ( ( Fin 2 ) → ℝ ) , ( ( f x ) = z ) ) } = s ) ) } = PutnamBench.putnam_1969_a1_solution )
```

### `putnam_1969_a2` · `PutnamBench.putnam_1969_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( D : ( ( n : ℕ ) → ( Matrix ( Fin n ) ( Fin n ) ℝ ) ) ) , ∀ ( _ : ( D = ( fun ( n : ℕ ) ( i j : ( Fin n ) ) => ( abs ( ( i : ℝ ) - j ) ) ) ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 2 ) ) , ( ( Matrix.det ( D n ) ) = ( ( ( ( - 1 ) ^ ( ( n : ℤ ) - 1 ) ) * ( n - 1 ) ) * ( 2 ^ ( ( n : ℤ ) - 2 ) ) ) )
```

### `putnam_1969_a4` · `PutnamBench.putnam_1969_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( Filter.Tendsto ( fun ( n : ℤ ) => ( ∑ i ∈ Finset.Icc 1 n , ( ( ( - 1 ) ^ ( i + 1 ) ) * ( ( i : ℝ ) ^ ( - i ) ) ) ) ) Filter.atTop ( nhds ( Calculus.integralOver ( Set.Ioo ( 0 : ℝ ) 1 ) ( fun x => ( x ^ x ) ) ) ) )
```

### `putnam_1969_a5` · `PutnamBench.putnam_1969_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x0 y0 t : ℝ ) , ∀ ( _ : ( 0 < t ) ) , ( x0 = y0 ) ↔ ( ( ∃ x y u : ( ℝ → ℝ ) , ( ( Differentiable ℝ x ) ) ∧ ( ( ( Differentiable ℝ y ) ) ∧ ( ( ( _root_.Continuous u ) ) ∧ ( ( ( ( deriv ( x : ℝ → _ ) ) = ( ( ( - 2 ) • y ) + u ) ) ) ∧ ( ( ( ( deriv ( y : ℝ → _ ) ) = ( ( ( - 2 ) • x ) + u ) ) ) ∧ ( ( ( ( x 0 ) = x0 ) ) ∧ ( ( ( ( y 0 ) = y0 ) ) ∧ ( ( ( ( x t ) = 0 ) ) ∧ ( ( ( y t ) = 0 ) ) ) ) ) ) ) ) ) ) )
```

### `putnam_1969_a6` · `PutnamBench.putnam_1969_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ( ℕ → ℝ ) ) , ∀ ( y : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 2 ≤ n → ( ( y n ) = ( ( x ( IRStatement.natSub n 1 ) ) + ( 2 * ( x n ) ) ) ) ) ) , ∀ ( _ : ( ∃ c : ℝ , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( y m ) : ℝ ) ) Filter.atTop ( nhds c ) ) ) ) , ( ∃ C : ℝ , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( x m ) : ℝ ) ) Filter.atTop ( nhds C ) ) )
```

Grammar regression for Decade1960A: 48134/48134 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## Decade1960B

SHA-256 of the checked page: `079257ca47661b29f517293e7c208a7fd26acb2f24d62cda02cb32f30870433f`
SHA-256 of the Lean files that declare its statements: `77df007f185cc40d164e5772a9d4603735cd33c215092042bbe238adbd704d30`

### `putnam_1962_b1` · `PutnamBench.putnam_1962_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ( ℕ → ( ℝ → ℝ ) ) ) , ∀ ( x y : ℝ ) , ∀ ( n : ℕ ) , ∀ ( _ : ( ( p 0 ) = ( fun _ => 1 ) ) ) , ∀ ( _ : ( ∀ m : ℕ , ∀ ( _ : ( m > 0 ) ) , ( ( p m ) = ( fun t => ( ∏ i ∈ Finset.range m , ( t - ( i : ℝ ) ) ) ) ) ) ) , ( ( p n ( x + y ) ) = ( ∑ k ∈ Finset.range ( n + 1 ) , ( ( ( Nat.choose n k ) * ( p k x ) ) * ( p ( IRStatement.natSub n k ) y ) ) ) )
```

### `putnam_1962_b2` · `PutnamBench.putnam_1962_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∃ f : ( ℝ → ( Set PNat ) ) , ∀ ( a b : ℝ ) , ∀ ( _ : ( a < b ) ) , ( ( f a ) ⊂ ( f b ) ) )
```

### `putnam_1962_b3` · `PutnamBench.putnam_1962_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ∀ ( _ : ( ( Convex ℝ S ) ∧ ( 0 ∈ S ) ) ) , ∀ ( _ : ( ( 0 ∈ ( _root_.interior S ) ) ∨ ( _root_.IsClosed S ) ) ) , ∀ ( _ : ( ∀ P : ( EuclideanSpace ℝ ( Fin 2 ) ) , ∀ ( _ : ( P ≠ 0 ) ) , ( ∃ Q : ( EuclideanSpace ℝ ( Fin 2 ) ) , ( ( _root_.SameRay ℝ P Q ) ∧ ( Q ∉ S ) ) ) ) ) , ( Bornology.IsBounded S )
```

### `putnam_1962_b5` · `PutnamBench.putnam_1962_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℤ ) , ∀ ( _ : ( n > 1 ) ) , ( ( ( ( ( ( 3 * n ) + 1 ) / ( ( 2 * n ) + 2 ) ) : ℝ ) < ( ( ∑ ( i : ↥ ( Finset.Icc 1 n ) ) , ( ( i / n ) ^ n ) ) : ℝ ) ) ∧ ( ( ∑ ( i : ↥ ( Finset.Icc 1 n ) ) , ( ( ( i : ℝ ) / n ) ^ n ) ) < 2 ) )
```

### `putnam_1962_b6` · `PutnamBench.putnam_1962_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( a b : ( ℕ → ℝ ) ) , ∀ ( xs : ( Set ℝ ) ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : @Eq ( ℝ → ℝ ) f ( fun x => ( ∑ k ∈ Finset.Icc 0 n , ( ( ( a k ) * ( Real.sin ( k * x ) ) ) + ( ( b k ) * ( Real.cos ( k * x ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ x ∈ ( Set.Icc ( 0 : ℝ ) ( 2 * Real.pi ) ) , ( ( abs ( f x ) ) ≤ 1 ) ) ) , ∀ ( _ : ( ( ( Set.ncard xs ) = ( 2 * n ) ) ∧ ( xs ⊆ ( Set.Ico ( 0 : ℝ ) ( 2 * Real.pi ) ) ) ) ) , ∀ ( _ : ( ∀ x ∈ xs , ( ( abs ( f x ) ) = 1 ) ) ) , ∀ ( _ : ( ¬ ( ∃ c : ℝ , ( f = ( fun ( x : ℝ ) => c ) ) ) ) ) , ( ∃ d : ℝ , ( f = ( fun ( x : ℝ ) => ( Real.cos ( ( n * x ) + d ) ) ) ) )
```

### `putnam_1963_b1` · `PutnamBench.putnam_1963_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℤ ) , ( ( ( ( ( Calculus.HasVariable.x ^ 2 ) - Calculus.HasVariable.x ) + ( a : ( Polynomial ℤ ) ) ) ∣ ( ( ( Calculus.HasVariable.x ^ 13 ) + Calculus.HasVariable.x ) + 90 ) ) ↔ ( a = PutnamBench.putnam_1963_b1_solution ) )
```

### `putnam_1963_b2` · `PutnamBench.putnam_1963_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : _ ) , ∀ ( _ : S = { r : ℝ | ( ∃ m n : ℤ , ( ( ( 2 ^ m ) * ( 3 ^ n ) ) = r ) ) } ) , ( ( ( Set.Ioi ( 0 : ℝ ) ) ⊆ ( _root_.closure S ) ) ↔ PutnamBench.putnam_1963_b2_solution )
```

### `putnam_1963_b3` · `PutnamBench.putnam_1963_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ( f ∈ PutnamBench.putnam_1963_b3_solution ) ↔ ( ( ( ContDiff ℝ 1 f ) ) ∧ ( ( ( Differentiable ℝ ( deriv ( f : ℝ → _ ) ) ) ) ∧ ( ( ∀ ( x y : ℝ ) , ( ( ( ( f x ) ^ 2 ) - ( ( f y ) ^ 2 ) ) = ( ( f ( x + y ) ) * ( f ( x - y ) ) ) ) ) ) ) )
```

### `putnam_1963_b5` · `PutnamBench.putnam_1963_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℤ → ℝ ) ) , ∀ ( _ : ( ∀ n : ℤ , ∀ ( _ : ( n ≥ 1 ) ) , ( ∀ ( k : ℤ ) , ( ( n ≤ k ) ∧ ( k ≤ ( 2 * n ) ) ) → ( ( 0 ≤ ( a k ) ) ∧ ( ( a k ) ≤ ( 100 * ( a n ) ) ) ) ) ) ) , ∀ ( _ : ( ∃ S : ℝ , ( Filter.Tendsto ( fun ( N : ℕ ) => ( ( ∑ ( n : Fin N ) , ( a n ) ) : ℝ ) ) Filter.atTop ( nhds S ) ) ) ) , ( Filter.Tendsto ( fun ( n : ℤ ) => ( n * ( a n ) ) ) Filter.atTop ( nhds 0 ) )
```

### `putnam_1963_b6` · `PutnamBench.putnam_1963_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( d : ℕ ) , ∀ ( S : ( ( Set ( ( Fin d ) → ℝ ) ) → ( Set ( ( Fin d ) → ℝ ) ) ) ) , ∀ ( _ : @Eq ( ( Set ( ( Fin d ) → ℝ ) ) → ( Set ( ( Fin d ) → ℝ ) ) ) S ( fun A => ( ⋃ p ∈ A , ( ⋃ q ∈ A , ( segment ℝ p q ) ) ) ) ) , ∀ ( A : ( ℕ → ( Set ( ( Fin d ) → ℝ ) ) ) ) , ∀ ( _ : ( ( 1 ≤ d ) ∧ ( d ≤ 3 ) ) ) , ∀ ( _ : ( Nonempty ( ↥ ( A 0 ) ) ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 1 ≤ n → ( ( A n ) = ( S ( A ( IRStatement.natSub n 1 ) ) ) ) ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 2 ) ) , ( ( A n ) = ( A ( n + 1 ) ) )
```

### `putnam_1964_b1` · `PutnamBench.putnam_1964_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( 0 < ( a n ) ) ) ) , ∀ ( _ : ( Summable ( fun ( n : ℕ ) => ( ( 1 / ( a n ) ) : ℝ ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( b n ) = ( Set.ncard { k : ℕ | ( ( a k ) ≤ n ) } ) ) ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ( b n ) / n ) : ℝ ) ) Filter.atTop ( nhds 0 ) )
```

### `putnam_1964_b2` · `PutnamBench.putnam_1964_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : Type _ ) [ Fintype S ] , ∀ [ _root_.Nonempty S ] , ∀ ( P : ( Finset ( Set S ) ) ) , ∀ ( _ : ( ∀ T ∈ P , ∀ U ∈ P , ( ( T ∩ U ) ≠ ∅ ) ) ) , ∀ ( _ : ( ¬ ( ∃ T : ( Set S ) , ( ( T ∉ P ) ∧ ( ∀ U ∈ P , ( ( T ∩ U ) ≠ ∅ ) ) ) ) ) ) , ( ( Finset.card P ) = ( 2 ^ ( IRStatement.natSub ( Fintype.card S ) 1 ) ) )
```

### `putnam_1964_b3` · `PutnamBench.putnam_1964_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ( _root_.Continuous f ) ∧ ( ∀ α : ℝ , ∀ ( _ : ( α > 0 ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( f ( n * α ) ) : ℝ ) ) Filter.atTop ( nhds 0 ) ) ) ) ) , ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( f x ) : ℝ ) ) Filter.atTop ( nhds 0 ) )
```

### `putnam_1964_b4` · `PutnamBench.putnam_1964_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
let W := ( Metric.sphere 0 1 ) ; ∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ∀ ( C : ( ( Fin n ) → ( Set ( EuclideanSpace ℝ ( Fin 3 ) ) ) ) ) , ∀ ( v : ( ( Fin n ) → ( EuclideanSpace ℝ ( Fin 3 ) ) ) ) , ∀ ( _ : ( ∀ i : ( Fin n ) , ( ( C i ) = ( W ∩ { x : ( EuclideanSpace ℝ ( Fin 3 ) ) | ( ( Inner.inner ℝ ( v i ) x ) = 0 ) } ) ) ) ) , ∀ ( _ : ( ∀ i : ( Fin n ) , ( ( v i ) ≠ 0 ) ) ) , ∀ ( _ : ( Function.Injective C ) ) , ∀ ( _ : ( ∀ x ∈ W , ∀ y ∈ W , ( ( Finset.card ( Finset.filter ( fun ( i : ( Fin n ) ) => ( { x , y } ⊆ ( C i ) ) ) Finset.univ ) ) ≤ 2 ) ) ) , ∀ ( region : ( ∀ ( R : ( Set ( EuclideanSpace ℝ ( Fin 3 ) ) ) ) , Prop ) ) , ∀ ( _ : ∀ ( R : ( Set ( EuclideanSpace ℝ ( Fin 3 ) ) ) ) , ( ( region R ) ↔ ( ( Set.Nonempty R ) ∧ ( ∃ sign : ( ( Fin n ) → _root_.SignType ) , ( ( ∀ i : ( Fin n ) , ( ( sign i ) ≠ 0 ) ) ∧ ( R = ( W ∩ { x : ( EuclideanSpace ℝ ( Fin 3 ) ) | ( ∀ i : ( Fin n ) , ( ( _root_.signHom ( Inner.inner ℝ ( v i ) x ) ) = ( sign i ) ) ) } ) ) ) ) ) ) ) , ( ( Set.ncard { R : ( Set ( EuclideanSpace ℝ ( Fin 3 ) ) ) | ( region R ) } ) = ( PutnamBench.putnam_1964_b4_solution n ) )
```

### `putnam_1964_b5` · `PutnamBench.putnam_1964_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ( ℕ → ℕ ) ) , ∀ ( _ : ( ( _root_.StrictMono a ) ∧ ( ∀ n : ℕ , ( ( a n ) > 0 ) ) ) ) , ∀ ( _ : ( ( ( b 0 ) = ( a 0 ) ) ∧ ( ∀ n : ℕ , ( ( b ( n + 1 ) ) = ( GCDMonoid.lcm ( b n ) ( a ( n + 1 ) ) ) ) ) ) ) , ( ∃ L : ℝ , ( Filter.Tendsto ( fun ( N : ℕ ) => ( ( ∑ n ∈ Finset.range N , ( 1 / ( b n ) ) ) : ℝ ) ) Filter.atTop ( nhds L ) ) )
```

### `putnam_1964_b6` · `PutnamBench.putnam_1964_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( D : _ ) , ∀ ( _ : D = { v : ( EuclideanSpace ℝ ( Fin 2 ) ) | ( ( Dist.dist 0 v ) ≤ 1 ) } ) , ∀ ( congruent : ( ∀ ( A B : ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , Prop ) ) , ∀ ( _ : ∀ ( A B : ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ( ( congruent A B ) ↔ ( ∃ f : ( ( EuclideanSpace ℝ ( Fin 2 ) ) → ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ( ( B = ( Set.image f A ) ) ∧ ( ∀ ( v w : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ( ( Dist.dist v w ) = ( Dist.dist ( f v ) ( f w ) ) ) ) ) ) ) ) , ( ¬ ( ∃ ( A B : ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ( ( congruent A B ) ∧ ( ( ( A ∩ B ) = ∅ ) ∧ ( ( A ∪ B ) = D ) ) ) ) )
```

### `putnam_1965_b1` · `PutnamBench.putnam_1965_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( Filter.Tendsto ( fun ( n : ℕ ) => ( ( Calculus.integralOver { x : ( ( Fin ( n + 1 ) ) → ℝ ) | ( ∀ k : ( Fin ( n + 1 ) ) , ( ( x k ) ∈ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) } ( fun x => ( ( Real.cos ( ( Real.pi / ( 2 * ( n + 1 ) ) ) * ( ∑ ( k : Fin ( n + 1 ) ) , ( x k ) ) ) ) ^ 2 ) ) ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_1965_b1_solution ) )
```

### `putnam_1965_b2` · `PutnamBench.putnam_1965_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 1 ) ) , ∀ ( won : ( ( Fin n ) → ( Fin n ) → Bool ) ) , ∀ ( _ : ( ∀ i : ( Fin n ) , ( ( won i i ) = Bool.false ) ) ) , ∀ ( _ : ( ∀ ( i j : ( Fin n ) ) , ( ∀ ( _ : ( i ≠ j ) ) , ( ( ( ( won i j ) = Bool.true ) ) = ( ( ( won j i ) ≠ Bool.true ) ) ) ) ) ) , ∀ ( w l : ( ( Fin n ) → ℤ ) ) , ∀ ( _ : ( w = ( fun ( r : ( Fin n ) ) => ( ∑ ( j : Fin n ) , ( if ir_h : ( ( won r j ) = Bool.true ) then 1 else 0 ) ) ) ) ) , ∀ ( _ : ( l = ( fun ( r : ( Fin n ) ) => ( ( n - 1 ) - ( w r ) ) ) ) ) , ( ( ∑ ( r : Fin n ) , ( ( w r ) ^ 2 ) ) = ( ∑ ( r : Fin n ) , ( ( l r ) ^ 2 ) ) )
```

### `putnam_1965_b3` · `PutnamBench.putnam_1965_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( Set.ncard { ( a , b , c ) : ( ℤ × ( ℤ × ℤ )) | ( ( 0 < a ) ∧ ( a ≤ b ) ∧ ( ( c > 0 ) ∧ ( ( ( ( a ^ 2 ) + ( b ^ 2 ) ) = ( c ^ 2 ) ) ∧ ( ( ( ( a * b ) / 2 ) : ℚ ) = ( ( 2 * ( ( a + b ) + c ) ) : ℚ ) ) ) ) ) } = 3 )
```

### `putnam_1965_b4` · `PutnamBench.putnam_1965_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f u v : ( ℕ → ( ℝ → ℝ ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n > 0 ) ) , ( ∀ x : ℝ , ( ( u n x ) = ( ∑ i ∈ Finset.Icc 0 ( IRStatement.natDiv n 2 ) , ( ( Nat.choose n ( 2 * i ) ) * ( x ^ i ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n > 0 ) ) , ( ∀ x : ℝ , ( ( v n x ) = ( ∑ i ∈ Finset.Icc 0 ( IRStatement.natDiv ( IRStatement.natSub n 1 ) 2 ) , ( ( Nat.choose n ( ( 2 * i ) + 1 ) ) * ( x ^ i ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n > 0 ) ) , ( ∀ x : ℝ , ( ( f n x ) = ( ( u n x ) / ( v n x ) ) ) ) ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ( match PutnamBench.putnam_1965_b4_solution with | ( ( p , q ) , s , g ) => ( ( ∀ x : ℝ , ( ∀ ( _ : ( ( v n x ) ≠ 0 ) ) , ∀ ( _ : ( ( v ( n + 1 ) x ) ≠ 0 ) ) , ∀ ( _ : ( ( q ( f n ) x ) ≠ 0 ) ) , ( ( f ( n + 1 ) x ) = ( ( p ( f n ) x ) / ( q ( f n ) x ) ) ) ) ) ∧ ( ( s = { x : ℝ | ( ∃ l : ℝ , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( f m x ) : ℝ ) ) Filter.atTop ( nhds l ) ) ) } ) ∧ ( ∀ x ∈ s , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( f m x ) : ℝ ) ) Filter.atTop ( nhds ( g x ) ) ) ) ) ) )
```

### `putnam_1965_b5` · `PutnamBench.putnam_1965_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( K : Type _ ) [ Fintype K ] , ∀ ( V E : ℕ ) , ∀ ( _ : ( V = ( Nat.card K ) ) ) , ∀ ( _ : ( ( 4 * E ) ≤ ( V ^ 2 ) ) ) , ( ∃ G : ( _root_.SimpleGraph K ) , ( ( ( Set.ncard ( SimpleGraph.edgeSet G ) ) = E ) ) ∧ ( ∀ ( a : K ) , ∀ ( w : ( SimpleGraph.Walk G a a ) ) , ( ( SimpleGraph.Walk.length w ) ≠ 3 ) ) )
```

### `putnam_1965_b6` · `PutnamBench.putnam_1965_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A B C D : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∀ ( S : ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ∀ ( _ : @Eq ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) S ( { A , B , C , D } ) ) , ∀ ( _ : ( Set.ncard S = 4 ) ) , ∀ ( through : ( ∀ ( _ : ( ℝ × ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) ( Q : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , Prop ) ) , ∀ ( _ : through = ( fun ( ( r , P ) : ( ℝ × ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) ( Q : ( EuclideanSpace ℝ ( Fin 2 ) ) ) => ( ( Dist.dist P Q ) = r ) ) ) , ∀ ( _ : ( ∀ ( r s : ℝ ) , ( ∀ ( P Q : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ( ∀ ( _ : ( ( through ( r , P ) A ) ∧ ( ( through ( r , P ) B ) ∧ ( ( through ( s , Q ) C ) ∧ ( through ( s , Q ) D ) ) ) ) ) , ( ∃ I : ( EuclideanSpace ℝ ( Fin 2 ) ) , ( ( through ( r , P ) I ) ∧ ( through ( s , Q ) I ) ) ) ) ) ) ) , ( ( Collinear ℝ S ) ) ∨ ( depends_only% [ A , B , C , D , S , through ] ( ∃ r : ℝ , ∃ P : ( EuclideanSpace ℝ ( Fin 2 ) ) , ∀ Q ∈ S , ( through ( r , P ) Q ) ) )
```

### `putnam_1966_b1` · `PutnamBench.putnam_1966_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 3 ) ) , ∀ ( L : ( ( ZMod n ) → ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ∀ ( _ : ( ∀ i : ( ZMod n ) , ( ( ( ( L i ) 0 ) ∈ ( Set.Icc ( 0 : ℝ ) 1 ) ) ∧ ( ( ( L i ) 1 ) ∈ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) ) ) , ∀ ( _ : ( ∀ ( i j k : ( ZMod n ) ) , ( ∀ ( _ : ( ( i ≠ j ) ∧ ( ( j ≠ k ) ∧ ( k ≠ i ) ) ) ) , ( ¬ ( Collinear ℝ { ( L i ) , ( L j ) , ( L k ) } ) ) ) ) ) , ∀ ( _ : ( ∀ i : ( ZMod n ) , ( ( ( segment ℝ ( L i ) ( L ( i + 1 ) ) ) ∩ ( _root_.interior ( convexHull ℝ { w : ( EuclideanSpace ℝ ( Fin 2 ) ) | ( ∃ j : ( ZMod n ) , ( ( L j ) = w ) ) } ) ) ) = ∅ ) ) ) , ( ( ∑ ( i : Fin n ) , ( ( Dist.dist ( L i ) ( L ( i + 1 ) ) ) ^ 2 ) ) ≤ 4 )
```

### `putnam_1966_b2` · `PutnamBench.putnam_1966_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( ℤ → ( Set ℤ ) ) ) , ∀ ( _ : @Eq ( ℤ → ( Set ℤ ) ) S ( fun n => { n , ( n + 1 ) , ( n + 2 ) , ( n + 3 ) , ( n + 4 ) , ( n + 5 ) , ( n + 6 ) , ( n + 7 ) , ( n + 8 ) , ( n + 9 ) } ) ) , ∀ ( n : ℤ ) , ∀ ( _ : ( n > 0 ) ) , ( ∃ k : ℤ , ( ( k ∈ ( S n ) ) ) ∧ ( ∀ m ∈ ( S n ) , ∀ ( _ : ( k ≠ m ) ) , ( _root_.IsCoprime m k ) ) )
```

### `putnam_1966_b3` · `PutnamBench.putnam_1966_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( p n ) > 0 ) ) ) , ∀ ( _ : ( ∃ r : ℝ , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( ∑ n ∈ Finset.Icc 1 m , ( 1 / ( p n ) ) ) : ℝ ) ) Filter.atTop ( nhds r ) ) ) ) , ( ∃ r : ℝ , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( ∑ n ∈ Finset.Icc 1 m , ( ( ( p n ) * ( n ^ 2 ) ) / ( ( ∑ i ∈ Finset.Icc 1 n , ( p i ) ) ^ 2 ) ) ) : ℝ ) ) Filter.atTop ( nhds r ) ) )
```

### `putnam_1966_b4` · `PutnamBench.putnam_1966_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m n : ℕ ) , ∀ ( S : ( Finset ℕ ) ) , ∀ ( _ : ( ( ∀ i ∈ S , ( i > 0 ) ) ∧ ( ( Finset.card S ) = ( ( m * n ) + 1 ) ) ) ) , ( ∃ T : ( Finset ℕ ) , ( ( T ⊆ S ) ) ∧ ( ( ( ( ( Finset.card T ) = ( m + 1 ) ) ) ∧ ( ∀ j ∈ T , ∀ i ∈ T , ∀ ( _ : ( i ≠ j ) ) , ( ¬ ( j ∣ i ) ) ) ) ∨ ( ( ( ( Finset.card T ) = ( n + 1 ) ) ) ∧ ( ∀ i ∈ T , ∀ j ∈ T , ∀ ( _ : ( j < i ) ) , ( j ∣ i ) ) ) ) )
```

### `putnam_1966_b5` · `PutnamBench.putnam_1966_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ∀ ( _ : ( ( Finset.card S ) ≥ 3 ) ) , ∀ ( _ : ( ∀ s : ( Finset ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ( ∀ ( _ : ( s ⊆ S ) ) , ∀ ( _ : ( ( Finset.card s ) = 3 ) ) , ( ¬ ( Collinear ℝ ( SetLike.coe s ) ) ) ) ) ) , ( ∃ L : ( ( ZMod ( Finset.card S ) ) → ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ( ( ∀ p ∈ S , ( ExistsUnique ( fun ( i : ( ZMod ( Finset.card S ) ) ) => ( p = ( L i ) ) ) ) ) ) ∧ ( ∀ ( i j : ( ZMod ( Finset.card S ) ) ) , ∀ ( _ : ( i ≠ j ) ) , ∀ ( I : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∀ ( _ : ( ( I ∈ ( segment ℝ ( L i ) ( L ( i + 1 ) ) ) ) ∧ ( I ∈ ( segment ℝ ( L j ) ( L ( j + 1 ) ) ) ) ) ) , ( ( I = ( L i ) ) ) ∨ ( ( ( I = ( L ( i + 1 ) ) ) ) ∨ ( ( ( I = ( L j ) ) ∨ ( I = ( L ( j + 1 ) ) ) ) ) ) ) )
```

### `putnam_1966_b6` · `PutnamBench.putnam_1966_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( y : ( ℝ → ℝ ) ) , ∀ ( _ : ( ( Differentiable ℝ y ) ∧ ( Differentiable ℝ ( deriv ( y : ℝ → _ ) ) ) ) ) , ∀ ( _ : ( ( ( deriv ( ( deriv ( y : ℝ → _ ) ) : ℝ → _ ) ) + ( Real.exp * y ) ) = 0 ) ) , depends_only% [ y ] ( ∃ r s N : ℝ , ∀ ( x : ℝ ) , ∀ ( _ : ( x > N ) ) , ( ( r ≤ ( y x ) ) ∧ ( ( y x ) ≤ s ) ) )
```

### `putnam_1967_b1` · `PutnamBench.putnam_1967_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( r : ℝ ) , ∀ ( L : ( ( ZMod 6 ) → ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ∀ ( P Q R : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∀ ( _ : ( P = ( midpoint ℝ ( L 1 ) ( L 2 ) ) ) ) , ∀ ( _ : ( Q = ( midpoint ℝ ( L 3 ) ( L 4 ) ) ) ) , ∀ ( _ : ( R = ( midpoint ℝ ( L 5 ) ( L 0 ) ) ) ) , ∀ ( _ : ( r > 0 ) ) , ∀ ( _ : ( ∃ O : ( EuclideanSpace ℝ ( Fin 2 ) ) , ( ∀ i : ( ZMod 6 ) , ( ( Dist.dist O ( L i ) ) = r ) ) ) ) , ∀ ( _ : ( ∀ ( i j : ( ZMod 6 ) ) , ( ∀ ( _ : ( i ≠ j ) ) , ( ( ( i + 1 ) = j ) ∨ ( ( i = ( j + 1 ) ) ∨ ( ( ( segment ℝ ( L i ) ( L j ) ) ∩ ( _root_.interior ( convexHull ℝ { w : ( EuclideanSpace ℝ ( Fin 2 ) ) | ( ∃ k : ( ZMod 6 ) , ( ( L k ) = w ) ) } ) ) ) ≠ ∅ ) ) ) ) ) ) , ∀ ( _ : ( ( ( Dist.dist ( L 0 ) ( L 1 ) ) = r ) ∧ ( ( ( Dist.dist ( L 2 ) ( L 3 ) ) = r ) ∧ ( ( Dist.dist ( L 4 ) ( L 5 ) ) = r ) ) ) ) , ∀ ( _ : ( ( ( L 1 ) ≠ ( L 2 ) ) ∧ ( ( ( L 3 ) ≠ ( L 4 ) ) ∧ ( ( L 5 ) ≠ ( L 0 ) ) ) ) ) , ( ( ( Dist.dist P Q ) = ( Dist.dist R P ) ) ∧ ( ( Dist.dist Q R ) = ( Dist.dist P Q ) ) )
```

### `putnam_1967_b2` · `PutnamBench.putnam_1967_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p r A B C α β γ : ℝ ) , ∀ ( _ : ( ( 0 ≤ p ) ∧ ( p ≤ 1 ) ∧ ( ( 0 ≤ r ) ∧ ( r ≤ 1 ) ) ) ) , ∀ ( _ : ( ∀ ( x y : ℝ ) , ( ( ( ( p * x ) + ( ( 1 - p ) * y ) ) ^ 2 ) = ( ( ( A * ( x ^ 2 ) ) + ( ( B * x ) * y ) ) + ( C * ( y ^ 2 ) ) ) ) ) ) , ∀ ( _ : ( ∀ ( x y : ℝ ) , ( ( ( ( p * x ) + ( ( 1 - p ) * y ) ) * ( ( r * x ) + ( ( 1 - r ) * y ) ) ) = ( ( ( α * ( x ^ 2 ) ) + ( ( β * x ) * y ) ) + ( γ * ( y ^ 2 ) ) ) ) ) ) , ( ( ( Max.max ( Max.max A B ) C ) ≥ ( 4 / 9 ) ) ∧ ( ( Max.max ( Max.max α β ) γ ) ≥ ( 4 / 9 ) ) )
```

### `putnam_1967_b3` · `PutnamBench.putnam_1967_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f g : ( ℝ → ℝ ) ) , ∀ ( _ : ( ( _root_.Continuous f ) ∧ ( _root_.Continuous g ) ) ) , ∀ ( _ : ( ( Function.Periodic f 1 ) ∧ ( Function.Periodic g 1 ) ) ) , ( Filter.Tendsto ( fun ( n : ℤ ) => ( Calculus.integralOver ( Set.Ioo ( 0 : ℝ ) 1 ) ( fun x => ( ( f x ) * ( g ( n * x ) ) ) ) ) ) Filter.atTop ( nhds ( ( Calculus.integralOver ( Set.Ioo ( 0 : ℝ ) 1 ) ( fun x => ( f x ) ) ) * ( Calculus.integralOver ( Set.Ioo ( 0 : ℝ ) 1 ) ( fun x => ( g x ) ) ) ) ) )
```

### `putnam_1967_b4` · `PutnamBench.putnam_1967_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( lockers : ( ℕ → ( ( ↥ ( Calculus.numbersFrom 1 n ) ) → Bool ) ) ) , ∀ ( _ : ( n ≥ 1 ) ) , ∀ ( _ : ( ∀ i : ( ↥ ( Calculus.numbersFrom 1 n ) ) , ( ( lockers 0 i ) = Bool.false ) ) ) , ∀ ( _ : ( ∀ ( k : ℕ ) , ( ( 1 ≤ k ) ∧ ( k ≤ n ) ) → ( ∀ i : ( ↥ ( Calculus.numbersFrom 1 n ) ) , ( ( lockers k i ) = ( if ir_h : ( k ∣ i ) then ( Bool.not ( lockers ( IRStatement.natSub k 1 ) i ) ) else ( lockers ( IRStatement.natSub k 1 ) i ) ) ) ) ) ) , ∀ ( i : ( ↥ ( Calculus.numbersFrom 1 n ) ) ) , ( ( lockers n i ) = Bool.true ) ↔ ( ( ∃ j : ℤ , ( ( j ^ 2 ) = i ) ) )
```

### `putnam_1967_b5` · `PutnamBench.putnam_1967_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ( ( 1 / 2 ) = ( ∑ i ∈ Finset.range n , ( ( ( Nat.choose ( IRStatement.natSub ( n + i ) 1 ) i ) : ℚ ) * ( 2 ^ ( ( - ( n : ℤ ) ) - i ) ) ) ) )
```

### `putnam_1967_b6` · `PutnamBench.putnam_1967_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ → ℝ ) ) , ∀ ( _ : ( ( ∀ y : ℝ , ( Differentiable ℝ ( fun x => ( f x y ) ) ) ) ∧ ( ∀ x : ℝ , ( Differentiable ℝ ( fun y => ( f x y ) ) ) ) ) ) , ∀ ( _ : ( _root_.ContinuousOn (Function.uncurry (fun p₁ => (fun p₂ => ( f p₁ p₂ ) ) ) ) { p : ( ℝ × ℝ ) | ( ( ( ( Prod.fst p ) ^ 2 ) + ( ( Prod.snd p ) ^ 2 ) ) ≤ 1 ) } ) ) , ∀ ( _ : ( ∀ ( x y : ℝ ) , ( ∀ ( _ : ( ( ( x ^ 2 ) + ( y ^ 2 ) ) ≤ 1 ) ) , ( ( abs ( f x y ) ) ≤ 1 ) ) ) ) , ( ∃ x₀ y₀ : ℝ , ( ( ( ( x₀ ^ 2 ) + ( y₀ ^ 2 ) ) < 1 ) ∧ ( ( ( ( ( deriv ( ( fun x => ( f x y₀ ) ) : ℝ → _ ) ) x₀ ) ^ 2 ) + ( ( ( deriv ( ( fun y => ( f x₀ y ) ) : ℝ → _ ) ) y₀ ) ^ 2 ) ) ≤ 16 ) ) )
```

### `putnam_1968_b1` · `PutnamBench.putnam_1968_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( «Ω» : Type _ ) [ MeasureTheory.MeasureSpace «Ω» ] , let W := ( ir_named% MeasureTheory.MeasureSpace.volume [α] «Ω» ) ; ∀ [ MeasureTheory.IsProbabilityMeasure W ] , ∀ ( X Y : ( «Ω» → ℤ ) ) , ∀ ( _ : ( _root_.Measurable X ) ) , ∀ ( _ : ( _root_.Measurable Y ) ) , ∀ ( _ : ( Set.Finite ( Set.image X ( Set.univ : Set «Ω» ) ) ) ) , ∀ ( _ : ( Set.Finite ( Set.image Y ( Set.univ : Set «Ω» ) ) ) ) , ∀ ( k : ℤ ) , ( ( ENNReal.toReal ( W { «ω» : «Ω» | ( ( Min.min ( X «ω» ) ( Y «ω» ) ) = k ) } ) ) = ( PutnamBench.putnam_1968_b1_solution ( ENNReal.toReal ( W ( Set.preimage X ( { k } ) ) ) ) ( ENNReal.toReal ( W ( Set.preimage Y ( { k } ) ) ) ) ( ENNReal.toReal ( W { «ω» : «Ω» | ( ( Max.max ( X «ω» ) ( Y «ω» ) ) = k ) } ) ) ) )
```

### `putnam_1968_b2` · `PutnamBench.putnam_1968_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( G : Type _ ) [ _root_.Group G ] , ∀ ( _ : ( _root_.Finite G ) ) , ∀ ( A : ( Set G ) ) , ∀ ( _ : ( ( ( Set.ncard A ) : ℚ ) > ( ( ( Nat.card G ) / 2 ) : ℚ ) ) ) , ∀ ( g : G ) , ( ∃ x : G , ( ( x ∈ A ) ) ∧ ( ( ∃ y ∈ A , ( g = ( x * y ) ) ) ) )
```

### `putnam_1968_b4` · `PutnamBench.putnam_1968_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ( _root_.Continuous f ) ∧ ( ∃ r : ℝ , ( Filter.Tendsto ( fun ( y : ℝ ) => ( ( Calculus.integralOver ( Metric.ball 0 y ) ( fun x => ( f x ) ) ) : ℝ ) ) Filter.atTop ( nhds r ) ) ) ) ) , ( ∃ r : ℝ , ( ( Filter.Tendsto ( fun ( y : ℝ ) => ( ( Calculus.integralOver ( ( Metric.ball 0 y ) \ ( Metric.ball 0 ( 1 / y ) ) ) ( fun x => ( f ( x - ( 1 / x ) ) ) ) ) : ℝ ) ) Filter.atTop ( nhds r ) ) ∧ ( Filter.Tendsto ( fun ( y : ℝ ) => ( ( Calculus.integralOver ( Metric.ball 0 y ) ( fun x => ( f x ) ) ) : ℝ ) ) Filter.atTop ( nhds r ) ) ) )
```

### `putnam_1968_b5` · `PutnamBench.putnam_1968_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ℕ ) , ∀ ( _ : ( _root_.Prime p ) ) , ( ( Set.ncard { M : ( Matrix ( Fin 2 ) ( Fin 2 ) ( ZMod p ) ) | ( ( ( ( M 0 0 ) + ( M 1 1 ) ) = 1 ) ∧ ( ( ( ( M 0 0 ) * ( M 1 1 ) ) - ( ( M 0 1 ) * ( M 1 0 ) ) ) = 0 ) ) } ) = ( PutnamBench.putnam_1968_b5_solution p ) )
```

### `putnam_1968_b6` · `PutnamBench.putnam_1968_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ¬ ( ∃ K : ( ℕ → ( Set ℚ ) ) , ( ( ∀ n : ℕ , ( _root_.IsCompact ( K n ) ) ) ∧ ( ∀ S : ( Set ℚ ) , ( ∀ ( _ : ( _root_.IsCompact S ) ) , ( ∃ n : ℕ , ( S ⊆ ( K n ) ) ) ) ) ) ) )
```

### `putnam_1969_b1` · `PutnamBench.putnam_1969_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( _ : ( 24 ∣ ( n + 1 ) ) ) , ( 24 ∣ ( ∑ d ∈ ( Nat.divisors n ) , d ) )
```

### `putnam_1969_b2` · `PutnamBench.putnam_1969_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( ∀ ( n : ℕ ) , Prop ) ) , ∀ ( _ : ∀ ( n : ℕ ) , ( ( P n ) ↔ ( ∀ ( G : Type ) [ _root_.Group G ] , ( ∀ ( _ : ( _root_.Finite G ) ) , ( ∀ H : ( ( Fin n ) → ( _root_.Subgroup G ) ) , ( ∀ ( _ : ( ∀ i : ( Fin n ) , ( ( H i ) < ⊤ ) ) ) , ( ( ⋃ ( i : ( Fin n ) ) , ( SetLike.coe ( H i ) ) ) ⊂ ( Set.univ : Set G ) ) ) ) ) ) ) ) , ( ( P 2 ) ) ∧ ( ( ( P 3 ) ↔ PutnamBench.putnam_1969_b2_solution ) )
```

### `putnam_1969_b3` · `PutnamBench.putnam_1969_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( T : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 1 ≤ n → ( ( ( T n ) * ( T ( n + 1 ) ) ) = n ) ) ) , ∀ ( _ : ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ( T n ) / ( T ( n + 1 ) ) ) : ℝ ) ) Filter.atTop ( nhds 1 ) ) ) , ( ( Real.pi * ( ( T 1 ) ^ 2 ) ) = 2 )
```

### `putnam_1969_b5` · `PutnamBench.putnam_1969_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( _root_.StrictMono a ) ∧ ( ∀ x : ℕ , ( ( a x ) > 0 ) ) ) ) , ∀ ( _ : ( ∃ C : ℝ , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ∑ ( i : Fin n ) , ( 1 / ( a i ) ) ) : ℝ ) ) Filter.atTop ( nhds C ) ) ) ) , ∀ ( k : ( ℝ → ℕ ) ) , ∀ ( _ : @Eq ( ℝ → ℕ ) k ( fun x => ( Set.ncard { n : ℕ | ( ( a n ) ≤ x ) } ) ) ) , ( Filter.Tendsto ( fun ( t : ℝ ) => ( ( ( k t ) / t ) : ℝ ) ) Filter.atTop ( nhds 0 ) )
```

### `putnam_1969_b6` · `PutnamBench.putnam_1969_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A : ( Matrix ( Fin 3 ) ( Fin 2 ) ℝ ) ) , ∀ ( B : ( Matrix ( Fin 2 ) ( Fin 3 ) ℝ ) ) , ∀ ( p : ( ( Fin 3 ) → ( Fin 3 ) → ℝ ) ) , ∀ ( _ : ( ( ( p 0 0 ) = 8 ) ∧ ( ( ( p 0 1 ) = 2 ) ∧ ( ( ( p 0 2 ) = ( - 2 ) ) ∧ ( ( ( p 1 0 ) = 2 ) ∧ ( ( ( p 1 1 ) = 5 ) ∧ ( ( ( p 1 2 ) = 4 ) ∧ ( ( ( p 2 0 ) = ( - 2 ) ) ∧ ( ( ( p 2 1 ) = 4 ) ∧ ( ( p 2 2 ) = 5 ) ) ) ) ) ) ) ) ) ) , ∀ ( _ : ( ( A * B ) = ( Matrix.of p ) ) ) , ( ( B * A ) = ( 9 * 1 ) )
```

Grammar regression for Decade1960B: 4395/4395 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## Decade1970A

SHA-256 of the checked page: `6060585626a6a48d72967cdfe81e5656816086ea491852f345f3024f1c2262b1`
SHA-256 of the Lean files that declare its statements: `d4ec0c20534b8410549713c3da39048c2052df98a36c09087842e5cfbb771b2c`

### `putnam_1970_a1` · `PutnamBench.putnam_1970_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( a > 0 ) ) , ∀ ( _ : ( b > 0 ) ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : @Eq ( ℝ → ℝ ) f ( fun x => ( ( Real.exp ( a * x ) ) * ( Real.cos ( b * x ) ) ) ) ) , ∀ ( p : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∃ c : ℝ , ( ( c > 0 ) ∧ ( ∀ x ∈ ( Metric.ball 0 c ) , ( ( ∑' ( n : ℕ ) , ( ( ( p n ) * ( x ^ n ) ) : ℝ ) ) = ( f x ) ) ) ) ) ) , ∀ ( S : _ ) , ∀ ( _ : S = { n : ℕ | ( ( p n ) = 0 ) } ) , ( ( S = ∅ ) ∨ ( ¬ ( Set.Finite S ) ) )
```

### `putnam_1970_a2` · `PutnamBench.putnam_1970_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A B C D E F G : ℝ ) , ∀ ( _ : ( ( ( B ^ 2 ) - ( ( 4 * A ) * C ) ) < 0 ) ) , ( ∃ δ : ℝ , ( ( δ > 0 ) ) ∧ ( ( ¬ ( ∃ ( x y : ℝ ) , ( ( ( 0 < ( ( x ^ 2 ) + ( y ^ 2 ) ) ) ∧ ( ( ( x ^ 2 ) + ( y ^ 2 ) ) < ( δ ^ 2 ) ) ) ∧ ( ( ( ( ( ( ( ( A * ( x ^ 2 ) ) + ( ( B * x ) * y ) ) + ( C * ( y ^ 2 ) ) ) + ( D * ( x ^ 3 ) ) ) + ( ( E * ( x ^ 2 ) ) * y ) ) + ( ( F * x ) * ( y ^ 2 ) ) ) + ( G * ( y ^ 3 ) ) ) = 0 ) ) ) ) ) )
```

### `putnam_1970_a3` · `PutnamBench.putnam_1970_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( L : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( ( L n ) ≤ List.length ( Nat.digits 10 n ) ) ∧ ( ( ∀ ( k : ℕ ) , k < ( L n ) → ( ( Calculus.entryOrZero ( Nat.digits 10 n ) k ) = ( Calculus.entryOrZero ( Nat.digits 10 n ) 0 ) ) ) ∧ ( ∀ ( _ : ( ( L n ) ≠ ( List.length ( Nat.digits 10 n ) ) ) ) , ( ( Calculus.entryOrZero ( Nat.digits 10 n ) ( L n ) ) ≠ ( Calculus.entryOrZero ( Nat.digits 10 n ) 0 ) ) ) ) ) ) ) , ( ( ∃ n : ℕ , ( ( ( Calculus.entryOrZero ( Nat.digits 10 ( n ^ 2 ) ) 0 ) ≠ 0 ) ∧ ( ( L ( n ^ 2 ) ) = ( Prod.fst PutnamBench.putnam_1970_a3_solution ) ) ) ) ) ∧ ( ( ∀ ( n : ℕ ) , ∀ ( _ : ( ( Calculus.entryOrZero ( Nat.digits 10 ( n ^ 2 ) ) 0 ) ≠ 0 ) ) , ( ( L ( n ^ 2 ) ) ≤ ( Prod.fst PutnamBench.putnam_1970_a3_solution ) ) ) ∧ ( ( ( ∃ m : ℕ , ( ( m ^ 2 ) = ( Prod.snd PutnamBench.putnam_1970_a3_solution ) ) ) ) ∧ ( ( ( ( L ( Prod.snd PutnamBench.putnam_1970_a3_solution ) ) = ( Prod.fst PutnamBench.putnam_1970_a3_solution ) ) ) ∧ ( ( ( ( Calculus.entryOrZero ( Nat.digits 10 ( Prod.snd PutnamBench.putnam_1970_a3_solution ) ) 0 ) ≠ 0 ) ) ∧ ( ∀ ( n : ℕ ) , ∀ ( _ : ( ( ( Calculus.entryOrZero ( Nat.digits 10 ( n ^ 2 ) ) 0 ) ≠ 0 ) ∧ ( ( L ( n ^ 2 ) ) = ( Prod.fst PutnamBench.putnam_1970_a3_solution ) ) ) ) , ( ( n ^ 2 ) ≥ ( Prod.snd PutnamBench.putnam_1970_a3_solution ) ) ) ) ) ) )
```

### `putnam_1970_a4` · `PutnamBench.putnam_1970_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ( ℕ → ℝ ) ) , ∀ ( _ : ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ( x ( n + 2 ) ) - ( x n ) ) : ℝ ) ) Filter.atTop ( nhds 0 ) ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ( ( x ( n + 1 ) ) - ( x n ) ) / ( n + 1 ) ) : ℝ ) ) Filter.atTop ( nhds 0 ) )
```

### `putnam_1971_a1` · `PutnamBench.putnam_1971_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Set ( ℤ × ( ℤ × ℤ )) ) ) , ∀ ( _ : ( Set.ncard S = 9 ) ) , ∀ ( L : ( ( ( ℤ × ( ℤ × ℤ )) × ( ℤ × ( ℤ × ℤ ) )) → ( Set ( ℝ × ( ℝ × ℝ )) ) ) ) , ∀ ( _ : @Eq ( ( ( ℤ × ( ℤ × ℤ )) × ( ℤ × ( ℤ × ℤ ) )) → ( Set ( ℝ × ( ℝ × ℝ )) ) ) L ( fun p => ( match p with | ( ( a , b , c ) , d , e , f ) => { q : ( ℝ × ( ℝ × ℝ )) | ( ∃ ( t : ℝ ) , ( ( 0 < t ) ∧ ( t < 1 ) ) ∧ ( ( ( ( t * a ) + ( ( 1 - t ) * d ) ) , ( ( t * b ) + ( ( 1 - t ) * e ) ) , ( ( t * c ) + ( ( 1 - t ) * f ) ) ) = q ) ) } ) ) ) , ( ∃ x y z : ℤ , ∃ P : ( ℤ × ( ℤ × ℤ )) , ∃ Q : ( ℤ × ( ℤ × ℤ )) , ( ( P ∈ S ) ∧ ( Q ∈ S ) ∧ ( ( P ≠ Q ) ∧ ( ( ( x : ℝ ) , ( y : ℝ ) , ( z : ℝ ) ) ∈ ( L ( P , Q ) ) ) ) ) )
```

### `putnam_1971_a2` · `PutnamBench.putnam_1971_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( Polynomial ℝ ) ) , ( ( ( ( P 0 ) = 0 ) ) ∧ ( ( ∀ x : ℝ , ( ( P ( ( x ^ 2 ) + 1 ) ) = ( ( ( P x ) ^ 2 ) + 1 ) ) ) ) ) ↔ ( P ∈ PutnamBench.putnam_1971_a2_solution )
```

### `putnam_1971_a3` · `PutnamBench.putnam_1971_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ( ℝ × ℝ ) ) , ∀ ( R : ℝ ) , ∀ ( _ : ( ( ( Prod.fst a ) = ( _root_.round ( Prod.fst a ) ) ) ∧ ( ( ( Prod.snd a ) = ( _root_.round ( Prod.snd a ) ) ) ∧ ( ( ( Prod.fst b ) = ( _root_.round ( Prod.fst b ) ) ) ∧ ( ( ( Prod.snd b ) = ( _root_.round ( Prod.snd b ) ) ) ∧ ( ( ( Prod.fst c ) = ( _root_.round ( Prod.fst c ) ) ) ∧ ( ( Prod.snd c ) = ( _root_.round ( Prod.snd c ) ) ) ) ) ) ) ) ) , ∀ ( _ : ( ( a ≠ b ) ∧ ( ( a ≠ c ) ∧ ( b ≠ c ) ) ) ) , ∀ ( _ : ( R > 0 ) ) , ∀ ( _ : ( ∃ C : ( ℝ × ℝ ) , ( ( ( Real.sqrt ( ( ( ( Prod.fst a ) - ( Prod.fst C ) ) ^ 2 ) + ( ( ( Prod.snd a ) - ( Prod.snd C ) ) ^ 2 ) ) ) = R ) ∧ ( ( ( Real.sqrt ( ( ( ( Prod.fst b ) - ( Prod.fst C ) ) ^ 2 ) + ( ( ( Prod.snd b ) - ( Prod.snd C ) ) ^ 2 ) ) ) = R ) ∧ ( ( Real.sqrt ( ( ( ( Prod.fst c ) - ( Prod.fst C ) ) ^ 2 ) + ( ( ( Prod.snd c ) - ( Prod.snd C ) ) ^ 2 ) ) ) = R ) ) ) ) ) , ( ( ( ( Real.sqrt ( ( ( ( Prod.fst a ) - ( Prod.fst b ) ) ^ 2 ) + ( ( ( Prod.snd a ) - ( Prod.snd b ) ) ^ 2 ) ) ) * ( Real.sqrt ( ( ( ( Prod.fst a ) - ( Prod.fst c ) ) ^ 2 ) + ( ( ( Prod.snd a ) - ( Prod.snd c ) ) ^ 2 ) ) ) ) * ( Real.sqrt ( ( ( ( Prod.fst b ) - ( Prod.fst c ) ) ^ 2 ) + ( ( ( Prod.snd b ) - ( Prod.snd c ) ) ^ 2 ) ) ) ) ≥ ( 2 * R ) )
```

### `putnam_1971_a5` · `PutnamBench.putnam_1971_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℤ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( a > b ) ) ) , ∀ ( pab : ( ∀ ( x y : ℤ ) , Prop ) ) , ∀ ( _ : ∀ ( x y : ℤ ) , ( ( pab x y ) ↔ ( ( Set.ncard { s : ℕ | ( ¬ ( ∃ ( m n : ℕ ) , ( ( ( m * x ) + ( n * y ) ) = s ) ) ) } = 35 ) ∧ ( ¬ ( ∃ ( m n : ℕ ) , ( ( ( m * x ) + ( n * y ) ) = 58 ) ) ) ) ) ) , ( pab a b ) ↔ ( ( ( a = ( Prod.fst PutnamBench.putnam_1971_a5_solution ) ) ∧ ( b = ( Prod.snd PutnamBench.putnam_1971_a5_solution ) ) ) )
```

### `putnam_1971_a6` · `PutnamBench.putnam_1971_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( c : ℝ ) , ∀ ( _ : ( ∀ n : ℤ , ∀ ( _ : ( n > 0 ) ) , ( ∃ m : ℤ , ( ( ( n ^ c ) : ℝ ) = ( m : ℝ ) ) ) ) ) , ( ∃ m : ℤ , ( ( m ≥ 0 ) ∧ ( c = m ) ) )
```

### `putnam_1972_a1` · `PutnamBench.putnam_1972_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( fourAP : ( ∀ ( n1 n2 n3 n4 : ℤ ) , Prop ) ) , ∀ ( _ : ∀ ( n1 n2 n3 n4 : ℤ ) , ( ( fourAP n1 n2 n3 n4 ) ↔ ( ( ( n4 - n3 ) = ( n3 - n2 ) ) ∧ ( ( n3 - n2 ) = ( n2 - n1 ) ) ) ) ) , ( ¬ ( ∃ r : ℕ , ( ( r > 0 ) ∧ ( ( ( r + 3 ) ≤ n ) ∧ ( fourAP ( Nat.choose n r ) ( Nat.choose n ( r + 1 ) ) ( Nat.choose n ( r + 2 ) ) ( Nat.choose n ( r + 3 ) ) ) ) ) ) )
```

### `putnam_1972_a2` · `PutnamBench.putnam_1972_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∀ ( S : ( Type u_1 ) ) , ∀ ( «∗» : ( Mul S ) ) , ∀ ( _ : ( ∀ ( x y : S ) , ( ( ( Calculus.star x ( Calculus.star x y ) ) = y ) ∧ ( ( Calculus.star ( Calculus.star y x ) x ) = y ) ) ) ) , ∀ ( x y : S ) , ( ( Calculus.star x y ) = ( Calculus.star y x ) ) ) ∧ ( ( ∃ S : ( Type u_2 ) , ∃ «∗» : ( Mul S ) , ( ∀ ( t y : S ) , ( ( ( Calculus.star t ( Calculus.star t y ) ) = y ) ∧ ( ( Calculus.star ( Calculus.star y t ) t ) = y ) ) ) ∧ ( ( ¬ ( ( ∀ ( t y z : S ) , ( ( Calculus.star t ( Calculus.star y z ) ) = ( Calculus.star ( Calculus.star t y ) z ) ) ) ) ) ) ) )
```

### `putnam_1972_a3` · `PutnamBench.putnam_1972_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( climit_exists : ( ( ℕ → ℝ ) → Prop ) ) , ∀ ( supercontinuous : ( ( ℝ → ℝ ) → Prop ) ) , ∀ ( _ : ( ∀ x : ( ℕ → ℝ ) , ( ( climit_exists x ) ↔ ( ∃ C : ℝ , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ( ∑ i ∈ Finset.range n , ( x i ) ) / n ) : ℝ ) ) Filter.atTop ( nhds C ) ) ) ) ) ) , ∀ ( _ : ( ∀ f : ( ℝ → ℝ ) , ( ( supercontinuous f ) ↔ ( ∀ x : ( ℕ → ℝ ) , ( ∀ ( _ : ( ∀ i : ℕ , ( ( x i ) ∈ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) ) , ∀ ( _ : ( climit_exists x ) ) , ( climit_exists ( fun i => ( f ( x i ) ) ) ) ) ) ) ) ) , ( { f : ( ℝ → ℝ ) | ( supercontinuous f ) } = PutnamBench.putnam_1972_a3_solution )
```

### `putnam_1972_a5` · `PutnamBench.putnam_1972_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 1 ) ) , ( ¬ ( ( n : ℤ ) ∣ ( ( 2 ^ n ) - 1 ) ) )
```

### `putnam_1972_a6` · `PutnamBench.putnam_1972_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( n : ℤ ) , ∀ ( _ : ( n ≥ 0 ) ) , ∀ ( _ : ( MeasureTheory.IntegrableOn f ( Set.Icc ( 0 : ℝ ) 1 ) MeasureTheory.MeasureSpace.volume ) ) , ∀ ( _ : ( ∀ ( i : ℤ ) , ( ( 0 ≤ i ) ∧ ( i ≤ ( n - 1 ) ) ) → ( ( Calculus.integralOver ( Set.Icc ( 0 : ℝ ) 1 ) ( fun x => ( ( x ^ i ) * ( f x ) ) ) ) = 0 ) ) ) , ∀ ( _ : ( ( Calculus.integralOver ( Set.Icc ( 0 : ℝ ) 1 ) ( fun x => ( ( x ^ n ) * ( f x ) ) ) ) = 1 ) ) , ( ∃ S : ( Set ℝ ) , ( ( S ⊆ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) ∧ ( ( ( _root_.MeasurableSet S ) ) ∧ ( ( ( ( Calculus.vol S ) > 0 ) ) ∧ ( ( ∀ x ∈ S , ( ( abs ( f x ) ) ≥ ( ( 2 ^ n ) * ( n + 1 ) ) ) ) ) ) ) )
```

### `putnam_1973_a1` · `PutnamBench.putnam_1973_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A B C X Y Z : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∀ ( _ : ( ¬ ( Collinear ℝ { A , B , C } ) ) ) , ∀ ( _ : ( X ∈ ( segment ℝ B C ) ) ) , ∀ ( _ : ( Y ∈ ( segment ℝ C A ) ) ) , ∀ ( _ : ( Z ∈ ( segment ℝ A B ) ) ) , ( ∀ ( _ : ( ( ( Dist.dist B X ) ≤ ( Dist.dist X C ) ) ∧ ( ( ( Dist.dist C Y ) ≤ ( Dist.dist Y A ) ) ∧ ( ( Dist.dist A Z ) ≤ ( Dist.dist Z B ) ) ) ) ) , ( ( Calculus.vol ( convexHull ℝ { X , Y , Z } ) ) ≥ ( ( 1 / 4 ) * ( Calculus.vol ( convexHull ℝ { A , B , C } ) ) ) ) ) ∧ ( ( ( InfSet.sInf { ( Calculus.vol ( convexHull ℝ { A , Z , Y } ) ) , ( Calculus.vol ( convexHull ℝ { B , X , Z } ) ) , ( Calculus.vol ( convexHull ℝ { C , Y , X } ) ) } ) ≤ ( Calculus.vol ( convexHull ℝ { X , Y , Z } ) ) ) )
```

### `putnam_1973_a2` · `PutnamBench.putnam_1973_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( L : ( List ℝ ) ) , ∀ ( _ : ( ( ( List.length L ) = 8 ) ∧ ( ∀ i : ( Fin ( List.length L ) ) , ( ( ( Calculus.entry L i ) = 1 ) ∨ ( ( Calculus.entry L i ) = ( - 1 ) ) ) ) ) ) , ∀ ( pluses : ℕ ) , ∀ ( _ : @Eq ℕ pluses ( ( Set.ncard { i : ( Fin ( List.length L ) ) | ( ( Calculus.entry L i ) = 1 ) } ) ) ) , ∀ ( S : ( ℕ → ℝ ) ) , ∀ ( _ : @Eq ( ℕ → ℝ ) S ( fun n => ( ∑ i ∈ Finset.Icc 1 n , ( ( Calculus.entry L ( i % 8 ) ) / i ) ) ) ) , ( ∀ ( _ : ( pluses = 4 ) ) , ( ∃ l : ℝ , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( S m ) : ℝ ) ) Filter.atTop ( nhds l ) ) ) ) ∧ ( PutnamBench.putnam_1973_a2_solution ↔ ( ∀ ( _ : ( ∃ l : ℝ , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( S m ) : ℝ ) ) Filter.atTop ( nhds l ) ) ) ) , ( pluses = 4 ) ) )
```

### `putnam_1973_a3` · `PutnamBench.putnam_1973_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( b : ( ℤ → ℝ ) ) , ∀ ( _ : @Eq ( ℤ → ℝ ) b ( fun n => ( InfSet.sInf { r : ℝ | ( ∃ k : ℤ , ( ( k > 0 ) ∧ ( ( k + ( n / k ) ) = r ) ) ) } ) ) ) , ∀ ( n : ℤ ) , ∀ ( _ : ( n > 0 ) ) , ( ( Nat.floor ( b n ) ) = ( Nat.floor ( Real.sqrt ( ( 4 * n ) + 1 ) ) ) )
```

### `putnam_1973_a4` · `PutnamBench.putnam_1973_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : @Eq ( ℝ → ℝ ) f ( fun x => ( ( ( 2 ^ x ) - 1 ) - ( x ^ 2 ) ) ) ) , ( PutnamBench.putnam_1973_a4_solution = ( Set.ncard { x : ℝ | ( ( f x ) = 0 ) } ) )
```

### `putnam_1973_a6` · `PutnamBench.putnam_1973_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( nint : ( ℕ → ( ( ( Fin ( 6 + 1 ) ) → ( ℝ × ℝ ) ) → ℕ ) ) ) , ∀ ( _ : @Eq ( ℕ → ( ( ( Fin ( 6 + 1 ) ) → ( ℝ × ℝ ) ) → ℕ ) ) nint ( fun n lines => ( Set.ncard { p : ( ℝ × ℝ ) | ( ExistsUnique ( fun ( S : ( Set ( Fin ( 6 + 1 ) ) ) ) => ( ( ( Set.ncard S ) = n ) ∧ ( p ∈ ( ⋂ i ∈ S , { pts : ( ℝ × ℝ ) | ( ( Prod.snd pts ) = ( ( ( Prod.fst ( lines i ) ) * ( Prod.fst pts ) ) + ( Prod.snd ( lines i ) ) ) ) } ) ) ) ) ) } ) ) ) , ( ¬ ( ∃ lines : ( ( Fin ( 6 + 1 ) ) → ( ℝ × ℝ ) ) , ( ( ∀ ( i j : ( Fin ( 6 + 1 ) ) ) , ( ∀ ( _ : ( i ≠ j ) ) , ( ( lines i ) ≠ ( lines j ) ) ) ) ∧ ( ( ( nint 3 lines ) ≥ 6 ) ∧ ( ( nint 2 lines ) ≥ 4 ) ) ) ) )
```

### `putnam_1974_a1` · `PutnamBench.putnam_1974_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( conspiratorial : ( ( Set ℤ ) → Prop ) ) , ∀ ( _ : ∀ ( S : ( Set ℤ ) ) , ( conspiratorial S ↔ ( ∀ a ∈ S , ∀ b ∈ S , ∀ c ∈ S , ( ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ) ∧ ( ∀ ( _ : ( ( a ≠ b ) ∧ ( ( b ≠ c ) ∧ ( a ≠ c ) ) ) ) , ( ( ( Int.gcd a b ) > 1 ) ∨ ( ( ( Int.gcd b c ) > 1 ) ∨ ( ( Int.gcd a c ) > 1 ) ) ) ) ) ) ) ) , ( IsGreatest { k : _root_.ENat | ( ∃ S : ( Set ℤ ) , ( ( S ⊆ ( Calculus.numbersFrom 1 16 ) ) ∧ ( ( conspiratorial S ) ∧ ( ( Set.encard S ) = k ) ) ) ) } PutnamBench.putnam_1974_a1_solution )
```

### `putnam_1974_a3` · `PutnamBench.putnam_1974_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( _ : ( ∀ p : ℕ , ( ∀ ( _ : ( ( Nat.Prime p ) ∧ ( p > 2 ) ) ) , ( ( ∃ m n : ℤ , ( p = ( ( m ^ 2 ) + ( n ^ 2 ) ) ) ) ↔ ( Nat.ModEq 4 p 1 ) ) ) ) ) , ∀ ( p : ℕ ) , ( ( ( ( Nat.Prime p ) ) ∧ ( ( ( p > 2 ) ) ∧ ( ( ∃ x y : ℤ , ( p = ( ( x ^ 2 ) + ( 16 * ( y ^ 2 ) ) ) ) ) ) ) ) ↔ ( p ∈ ( Prod.fst PutnamBench.putnam_1974_a3_solution ) ) ) ∧ ( ( ( ( Nat.Prime p ) ) ∧ ( ( ( p > 2 ) ) ∧ ( ( ∃ x y : ℤ , ( p = ( ( ( 4 * ( x ^ 2 ) ) + ( ( 4 * x ) * y ) ) + ( 5 * ( y ^ 2 ) ) ) ) ) ) ) ) ↔ ( p ∈ ( Prod.snd PutnamBench.putnam_1974_a3_solution ) ) )
```

### `putnam_1974_a4` · `PutnamBench.putnam_1974_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ( ( ( 1 / ( 2 ^ ( IRStatement.natSub n 1 ) ) ) * ( ∑ k ∈ Finset.Icc 0 ( Nat.floor ( IRStatement.natDiv n 2 ) ) , ( ( IRStatement.natSub n ( 2 * k ) ) * ( Nat.choose n k ) ) ) ) = ( PutnamBench.putnam_1974_a4_solution n ) )
```

### `putnam_1974_a6` · `PutnamBench.putnam_1974_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( hdivnallx : ( ∀ ( f : ( Polynomial ℤ ) ) , Prop ) ) , ∀ ( _ : hdivnallx = ( fun ( f : ( Polynomial ℤ ) ) => ( ( Polynomial.Monic f ) ∧ ( ∀ x : ℤ , ( ( 10 ^ 6 ) ∣ ( f x ) ) ) ) ) ) , ( ( InfSet.sInf { d : ℕ | ( ∃ f : ( Polynomial ℤ ) , ( ( hdivnallx f ) ∧ ( d = ( Polynomial.natDegree f ) ) ) ) } ) = PutnamBench.putnam_1974_a6_solution )
```

### `putnam_1975_a1` · `PutnamBench.putnam_1975_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( nab nxy : ( ( ℤ × ( ℤ × ℤ )) → Prop ) ) , ∀ ( _ : ( nab = ( fun ( ( n , a , b ) : ( ℤ × ( ℤ × ℤ )) ) => ( ( n : ℚ ) = ( ( ( ( ( a ^ 2 ) + a ) / 2 ) + ( ( ( b ^ 2 ) + b ) / 2 ) ) : ℚ ) ) ) ) ) , ∀ ( _ : ( nxy = ( fun ( ( n , a , b ) : ( ℤ × ( ℤ × ℤ )) ) => ( ( ( 4 * n ) + 1 ) = ( ( a ^ 2 ) + ( b ^ 2 ) ) ) ) ) ) , ( ∀ ( n a b : ℤ ) , ∀ ( _ : ( nab ( n , a , b ) ) ) , ( nxy ( n , ( ( Prod.fst PutnamBench.putnam_1975_a1_solution ) ( a , b ) ) , ( ( Prod.snd PutnamBench.putnam_1975_a1_solution ) ( a , b ) ) ) ) ) ∧ ( ∀ ( n : ℤ ) , ∀ ( _ : ( ∃ x y : ℤ , ( nxy ( n , x , y ) ) ) ) , ( ∃ a b : ℤ , ( nab ( n , a , b ) ) ) )
```

### `putnam_1975_a2` · `PutnamBench.putnam_1975_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( b c : ℝ ) , ( ∀ ( z : ℂ ) , ∀ ( _ : ( ( Polynomial.eval z ( ( ( Calculus.HasVariable.x ^ 2 ) + ( b * Calculus.HasVariable.x ) ) + c ) ) = 0 ) ) , ( ( Norm.norm z ) < 1 ) ) ↔ ( PutnamBench.putnam_1975_a2_solution ( b , c ) )
```

### `putnam_1975_a3` · `PutnamBench.putnam_1975_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℝ ) , ∀ ( _ : ( ( 0 < a ) ∧ ( a < b ) ∧ ( b < c ) ) ) , ∀ ( P : ( ( ℝ × ( ℝ × ℝ )) → Prop ) ) , ∀ ( f : ( ( ℝ × ( ℝ × ℝ )) → ℝ ) ) , ∀ ( _ : ( P = ( fun ( ( x , y , z ) : ( ℝ × ( ℝ × ℝ )) ) => ( ( x ≥ 0 ) ∧ ( y ≥ 0 ) ∧ ( z ≥ 0 ) ∧ ( ( ( ( x ^ b ) + ( y ^ b ) ) + ( z ^ b ) ) = 1 ) ) ) ) ) , ∀ ( _ : ( f = ( fun ( ( x , y , z ) : ( ℝ × ( ℝ × ℝ )) ) => ( ( ( x ^ a ) + ( y ^ b ) ) + ( z ^ c ) ) ) ) ) , ( ( ( P ( ( Prod.fst PutnamBench.putnam_1975_a3_solution ) ( a , b , c ) ) ) ) ∧ ( ∀ ( x y z : ℝ ) , ∀ ( _ : ( P ( x , y , z ) ) ) , ( ( f ( x , y , z ) ) ≤ ( f ( ( Prod.fst PutnamBench.putnam_1975_a3_solution ) ( a , b , c ) ) ) ) ) ) ∧ ( ( ( P ( ( Prod.snd PutnamBench.putnam_1975_a3_solution ) ( a , b , c ) ) ) ) ∧ ( ∀ ( x y z : ℝ ) , ∀ ( _ : ( P ( x , y , z ) ) ) , ( ( f ( x , y , z ) ) ≥ ( f ( ( Prod.snd PutnamBench.putnam_1975_a3_solution ) ( a , b , c ) ) ) ) ) )
```

### `putnam_1975_a4` · `PutnamBench.putnam_1975_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m : ℕ ) , ∀ ( _ : ( ( _root_.Odd m ) ∧ ( m > 1 ) ) ) , ∀ ( «θ» : ℂ ) , ∀ ( _ : @Eq ℂ «θ» ( ( Complex.exp ( ( ( 2 * Real.pi ) * Complex.I ) / ( 2 * m ) ) ) ) ) , ( ( 1 / ( 1 - «θ» ) ) = ( ( Polynomial.aeval «θ» ) ( PutnamBench.putnam_1975_a4_solution m ) ) )
```

### `putnam_1975_a5` · `PutnamBench.putnam_1975_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( I : ( _root_.Interval ℝ ) ) , ∀ ( f y₁ y₂ : ( ℝ → ℝ ) ) , ∀ ( _ : ( _root_.Continuous f ) ) , ∀ ( _ : ( ( ContDiff ℝ 2 y₁ ) ∧ ( ContDiff ℝ 2 y₂ ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( ( iteratedDeriv 2 ( y₁ : ℝ → _ ) ) x ) = ( ( f x ) * ( y₁ x ) ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( ( iteratedDeriv 2 ( y₂ : ℝ → _ ) ) x ) = ( ( f x ) * ( y₂ x ) ) ) ) ) , ∀ ( _ : ( ∀ ( c1 c2 : ℝ ) , ( ∀ ( _ : ( ∀ x : ℝ , ( ( ( c1 * ( y₁ x ) ) + ( c2 * ( y₂ x ) ) ) = 0 ) ) ) , ( ( c1 = 0 ) ∧ ( c2 = 0 ) ) ) ) ) , ∀ ( _ : ( ∀ x ∈ I , ( ( ( y₁ x ) > 0 ) ∧ ( ( y₂ x ) > 0 ) ) ) ) , ( ∃ c : ℝ , ( ( c > 0 ) ) ∧ ( let z := ( fun x => ( c * ( Real.sqrt ( ( y₁ x ) * ( y₂ x ) ) ) ) ) ; ∀ x ∈ I , ( ( ( ( iteratedDeriv 2 ( z : ℝ → _ ) ) x ) + ( 1 / ( ( z x ) ^ 3 ) ) ) = ( ( f x ) * ( z x ) ) ) ) )
```

### `putnam_1976_a2` · `PutnamBench.putnam_1976_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P Q : ( MvPolynomial ( Fin 2 ) ℤ ) ) , let K := ( MvPolynomial.aeval ( ![ P , Q ] ) ) ; ∀ ( _ : ( P = ( ( ( ( MvPolynomial.X 0 ) ^ 2 ) * ( MvPolynomial.X 1 ) ) + ( ( MvPolynomial.X 0 ) * ( ( MvPolynomial.X 1 ) ^ 2 ) ) ) ) ) , ∀ ( _ : ( Q = ( ( ( ( MvPolynomial.X 0 ) ^ 2 ) + ( ( MvPolynomial.X 0 ) * ( MvPolynomial.X 1 ) ) ) + ( ( MvPolynomial.X 1 ) ^ 2 ) ) ) ) , ∀ ( F G : ( ℕ → ( MvPolynomial ( Fin 2 ) ℤ ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( F n ) = ( ( ( ( ( MvPolynomial.X 0 ) + ( MvPolynomial.X 1 ) ) ^ n ) - ( ( MvPolynomial.X 0 ) ^ n ) ) - ( ( MvPolynomial.X 1 ) ^ n ) ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( G n ) = ( ( ( ( ( MvPolynomial.X 0 ) + ( MvPolynomial.X 1 ) ) ^ n ) + ( ( MvPolynomial.X 0 ) ^ n ) ) + ( ( MvPolynomial.X 1 ) ^ n ) ) ) ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ( ∃ A : ( MvPolynomial ( Fin 2 ) ℤ ) , ( ( ( F n ) = ( K A ) ) ∨ ( ( G n ) = ( K A ) ) ) )
```

### `putnam_1976_a3` · `PutnamBench.putnam_1976_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { ( t , r , q , s ) : ( ℕ × ( ℕ × ( ℕ × ℕ ) )) | ( ( Nat.Prime t ) ∧ ( ( Nat.Prime q ) ∧ ( ( r > 1 ) ∧ ( s > 1 ) ∧ ( ( abs ( ( ( t : ℤ ) ^ r ) - ( q ^ s ) ) ) = 1 ) ) ) ) } = PutnamBench.putnam_1976_a3_solution )
```

### `putnam_1976_a4` · `PutnamBench.putnam_1976_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c d : ℤ ) , ∀ ( r : ℝ ) , ∀ ( P Q : ( Polynomial ℚ ) ) , ∀ ( _ : ( ( P = ( ( ( ( Calculus.HasVariable.x ^ 3 ) + ( a * ( Calculus.HasVariable.x ^ 2 ) ) ) + ( b * Calculus.HasVariable.x ) ) - 1 ) ) ∧ ( ( ( P r ) = 0 ) ∧ ( _root_.Irreducible P ) ) ) ) , ∀ ( _ : ( ( Q = ( ( ( ( Calculus.HasVariable.x ^ 3 ) + ( c * ( Calculus.HasVariable.x ^ 2 ) ) ) + ( d * Calculus.HasVariable.x ) ) + 1 ) ) ∧ ( ( Q ( r + 1 ) ) = 0 ) ) ) , ( ∃ s : ℝ , ( ( ( P s ) = 0 ) ) ∧ ( ( ( s = ( ( Prod.fst PutnamBench.putnam_1976_a4_solution ) r ) ) ∨ ( s = ( ( Prod.snd PutnamBench.putnam_1976_a4_solution ) r ) ) ) ) )
```

### `putnam_1976_a6` · `PutnamBench.putnam_1976_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ContDiff ℝ 2 f ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( abs ( f x ) ) ≤ 1 ) ) ) , ∀ ( _ : ( ( ( ( f 0 ) ^ 2 ) + ( ( ( deriv ( f : ℝ → _ ) ) 0 ) ^ 2 ) ) = 4 ) ) , ( ∃ y : ℝ , ( ( ( f y ) + ( ( iteratedDeriv 2 ( f : ℝ → _ ) ) y ) ) = 0 ) )
```

### `putnam_1977_a1` · `PutnamBench.putnam_1977_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( y : ( ℝ → ℝ ) ) , ∀ ( _ : @Eq ( ℝ → ℝ ) y ( fun x => ( ( ( ( 2 * ( x ^ 4 ) ) + ( 7 * ( x ^ 3 ) ) ) + ( 3 * x ) ) - 5 ) ) ) , ∀ ( S : ( Finset ℝ ) ) , ∀ ( _ : ( ( Finset.card S ) = 4 ) ) , ∀ ( _ : ( Collinear ℝ { P : ( ( Fin 2 ) → ℝ ) | ( ( ( P 0 ) ∈ S ) ∧ ( ( P 1 ) = ( y ( P 0 ) ) ) ) } ) ) , ( ( ( ∑ x ∈ S , x ) / 4 ) = PutnamBench.putnam_1977_a1_solution )
```

### `putnam_1977_a2` · `PutnamBench.putnam_1977_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c d : ℝ ) , ∀ ( _ : ( a ≠ 0 ) ) , ∀ ( _ : ( b ≠ 0 ) ) , ∀ ( _ : ( c ≠ 0 ) ) , ∀ ( _ : ( d ≠ 0 ) ) , ( PutnamBench.putnam_1977_a2_solution a b c d ) ↔ ( ( ( ( ( a + b ) + c ) = d ) ∧ ( ( ( ( 1 / a ) + ( 1 / b ) ) + ( 1 / c ) ) = ( 1 / d ) ) ) )
```

### `putnam_1977_a3` · `PutnamBench.putnam_1977_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f g h : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( ( h ( x + 1 ) ) + ( h ( x - 1 ) ) ) / 2 ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( g x ) = ( ( ( h ( x + 4 ) ) + ( h ( x - 4 ) ) ) / 2 ) ) ) ) , ( h = ( PutnamBench.putnam_1977_a3_solution f g ) )
```

### `putnam_1977_a4` · `PutnamBench.putnam_1977_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℝ ) , ∀ ( _ : ( ( 0 < x ) ∧ ( x < 1 ) ) ) , ( ( RatFunc.eval ( RingHom.id ℝ ) x PutnamBench.putnam_1977_a4_solution ) = ( ∑' ( n : ℕ ) , ( ( ( x ^ ( 2 ^ n ) ) / ( 1 - ( x ^ ( 2 ^ ( n + 1 ) ) ) ) ) : ℝ ) ) )
```

### `putnam_1977_a5` · `PutnamBench.putnam_1977_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p m n : ℕ ) , ∀ ( _ : ( Nat.Prime p ) ) , ∀ ( _ : ( m ≥ n ) ) , ( Nat.ModEq p ( Nat.choose ( p * m ) ( p * n ) ) ( Nat.choose m n ) )
```

### `putnam_1977_a6` · `PutnamBench.putnam_1977_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( X : ( Set ( ℝ × ℝ ) ) ) , ∀ ( _ : @Eq ( Set ( ℝ × ℝ ) ) X ( ( Set.prod ( Set.Icc ( 0 : ℝ ) 1 ) ( Set.Icc ( 0 : ℝ ) 1 ) ) ) ) , ∀ ( room : ( ( ℝ × ℝ ) → ℝ ) ) , ∀ ( _ : @Eq ( ( ℝ × ℝ ) → ℝ ) room ( fun p => ( match p with | ( a , b ) => ( Min.min ( Min.min a ( 1 - a ) ) ( Min.min b ( 1 - b ) ) ) ) ) ) , ( ∀ ( f : ( ( ℝ × ℝ ) → ℝ ) ) , ∀ ( _ : ( _root_.Continuous f ) ) , ∀ ( _ : ( ∀ P ∈ X , ( ( intervalIntegral ( fun ( x : ℝ ) => ( intervalIntegral ( fun ( y : ℝ ) => ( f ( x , y ) ) ) ( ( Prod.snd P ) - ( room P ) ) ( ( Prod.snd P ) + ( room P ) ) MeasureTheory.volume ) ) ( ( Prod.fst P ) - ( room P ) ) ( ( Prod.fst P ) + ( room P ) ) MeasureTheory.volume ) = 0 ) ) ) , ∀ P ∈ X , ( ( f P ) = 0 ) ) ↔ PutnamBench.putnam_1977_a6_solution
```

### `putnam_1978_a1` · `PutnamBench.putnam_1978_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S T : ( Set ℤ ) ) , ∀ ( _ : ( S = { k : ℤ | ( ∃ j : ℤ , ( ( 0 ≤ j ) ∧ ( j ≤ 33 ) ∧ ( k = ( ( 3 * j ) + 1 ) ) ) ) } ) ) , ∀ ( _ : ( ( T ⊆ S ) ∧ ( Set.ncard T = 20 ) ) ) , ( ∃ m : ℤ , ( ( m ∈ T ) ) ∧ ( ( ∃ n ∈ T , ( ( m ≠ n ) ∧ ( ( m + n ) = 104 ) ) ) ) )
```

### `putnam_1978_a2` · `PutnamBench.putnam_1978_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( a b : ℝ ) , ∀ ( _ : ( a ≠ b ) ) , ∀ ( c : ( ( Fin n ) → ℝ ) ) , ∀ ( A : ( Matrix ( Fin n ) ( Fin n ) ℝ ) ) , ∀ ( _ : ( A = ( fun ( i j : ( Fin n ) ) => ( if ir_h : ( i < j ) then a else ( if ir_h : ( i > j ) then b else ( c i ) ) ) ) ) ) , ∀ ( p : ( ℝ → ℝ ) ) , ∀ ( _ : @Eq ( ℝ → ℝ ) p ( fun x => ( ∏ ( i : Fin n ) , ( ( c i ) - x ) ) ) ) , ( ( Matrix.det A ) = ( ( ( b * ( p a ) ) - ( a * ( p b ) ) ) / ( b - a ) ) )
```

### `putnam_1978_a3` · `PutnamBench.putnam_1978_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ( Polynomial ℝ ) ) , ∀ ( _ : @Eq ( Polynomial ℝ ) p ( ( ( ( ( 2 * ( ( Polynomial.X ^ 6 ) + 1 ) ) + ( 4 * ( ( Polynomial.X ^ 5 ) + Polynomial.X ) ) ) + ( 3 * ( ( Polynomial.X ^ 4 ) + ( Polynomial.X ^ 2 ) ) ) ) + ( 5 * ( Polynomial.X ^ 3 ) ) ) ) ) , ∀ ( I : ( ℕ → ℝ ) ) , ∀ ( _ : @Eq ( ℕ → ℝ ) I ( fun k => ( Calculus.integralOver ( Set.Ioi ( 0 : ℝ ) ) ( fun x => ( ( x ^ k ) / ( p x ) ) ) ) ) ) , ( IsLeast { y : ℝ | ( ∃ ( k : ℕ ) , ( ( 0 < k ) ∧ ( k < 5 ) ) ∧ ( ( I k ) = y ) ) } ( I PutnamBench.putnam_1978_a3_solution ) )
```

### `putnam_1978_a4` · `PutnamBench.putnam_1978_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( bypass : ( ( S : Type _ ) → [ _root_.Mul S ] → Prop ) ) , ∀ ( _ : ( bypass = ( fun ( S : Type _ ) ( «∗» : ( Mul S ) ) => ( ∀ ( a b c d : S ) , ( ( Calculus.star ( Calculus.star a b ) ( Calculus.star c d ) ) = ( Calculus.star a d ) ) ) ) ) ) , ( ∀ ( S : Type _ ) , ∀ ( «∗» : ( Mul S ) ) , ∀ ( _ : ( bypass S ) ) , ∀ ( a b c : S ) , ∀ ( _ : ( ( Calculus.star a b ) = c ) ) , ( ( ( Calculus.star c c ) = c ) ) ∧ ( ( ∀ d : S , ( ( Calculus.star a d ) = ( Calculus.star c d ) ) ) ) ) ∧ ( ( ∃ S : Type _ , ∃ «∗» : ( Mul S ) , ∃ t : ( Fintype S ) , ( ( bypass S ) ) ∧ ( ( ( ∀ a : S , ( ( Calculus.star a a ) = a ) ) ) ∧ ( ( ( ∃ a b : S , ( ( ( Calculus.star a b ) = a ) ∧ ( a ≠ b ) ) ) ) ∧ ( ( ∃ a b : S , ( ( Calculus.star a b ) ≠ a ) ) ) ) ) ) )
```

### `putnam_1978_a5` · `PutnamBench.putnam_1978_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( a : ( ( Fin n ) → ℝ ) ) , ∀ ( _ : ( ∀ i : ( Fin n ) , ( ( 0 < ( a i ) ) ∧ ( ( a i ) < Real.pi ) ) ) ) , ∀ ( «μ» : ℝ ) , ∀ ( _ : @Eq ℝ «μ» ( ( ∑ ( i : Fin n ) , ( ( a i ) / n ) ) ) ) , ( ( ∏ ( i : Fin n ) , ( ( Real.sin ( a i ) ) / ( a i ) ) ) ≤ ( ( ( Real.sin «μ» ) / «μ» ) ^ n ) )
```

### `putnam_1978_a6` · `PutnamBench.putnam_1978_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ∀ ( n : ℕ ) , ∀ ( _ : @Eq ℕ n ( ( Finset.card S ) ) ) , ∀ ( _ : ( n > 0 ) ) , ( ( ( Set.ncard { pair : ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) | ( ∃ P ∈ S , ∃ Q ∈ S , ( ( pair = { P , Q } ) ∧ ( ( Dist.dist P Q ) = 1 ) ) ) } ) : ℝ ) < ( ( 2 * ( n ^ ( ( 3 : ℝ ) / 2 ) ) ) : ℝ ) )
```

### `putnam_1979_a1` · `PutnamBench.putnam_1979_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( ∀ ( a : ( _root_.Multiset ℕ ) ) , Prop ) ) , ∀ ( _ : ∀ ( a : ( _root_.Multiset ℕ ) ) , ( ( P a ) ↔ ( ( ( Multiset.card a ) > 0 ) ∧ ( ( ∀ i ∈ a , ( i > 0 ) ) ∧ ( ( Multiset.sum a ) = 1979 ) ) ) ) ) , ( ( P PutnamBench.putnam_1979_a1_solution ) ) ∧ ( ∀ ( a : ( _root_.Multiset ℕ ) ) , ∀ ( _ : ( P a ) ) , ( ( Multiset.prod PutnamBench.putnam_1979_a1_solution ) ≥ ( Multiset.prod a ) ) )
```

### `putnam_1979_a2` · `PutnamBench.putnam_1979_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k : ℝ ) , ( ( ∃ f : ( ℝ → ℝ ) , ( ( _root_.Continuous f ) ) ∧ ( ( ∀ x : ℝ , ( ( f ( f x ) ) = ( k * ( x ^ 9 ) ) ) ) ) ) ) ↔ ( PutnamBench.putnam_1979_a2_solution k )
```

### `putnam_1979_a3` · `PutnamBench.putnam_1979_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( ( x n ) ≠ 0 ) ∧ ( ∀ ( _ : ( n ≥ 3 ) ) , ( ( x n ) = ( ( ( x ( IRStatement.natSub n 2 ) ) * ( x ( IRStatement.natSub n 1 ) ) ) / ( ( 2 * ( x ( IRStatement.natSub n 2 ) ) ) - ( x ( IRStatement.natSub n 1 ) ) ) ) ) ) ) ) ) , ( ∀ ( m : ℕ ) , ( ∃ n : ℕ , ( ( n > m ) ) ∧ ( ( ∃ a : ℤ , ( a = ( x n ) ) ) ) ) ) ↔ ( PutnamBench.putnam_1979_a3_solution ( ( x 1 ) , ( x 2 ) ) )
```

### `putnam_1979_a4` · `PutnamBench.putnam_1979_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A : ( ∀ ( _ : ( ( Finset ( ( Fin 2 ) → ℝ ) ) × ( Finset ( ( Fin 2 ) → ℝ ) ) ) ) , Prop ) ) , ∀ ( _ : A = ( fun ( ( R , B ) : ( ( Finset ( ( Fin 2 ) → ℝ ) ) × ( Finset ( ( Fin 2 ) → ℝ ) ) ) ) => ( ( ( Finset.card R ) = ( Finset.card B ) ) ∧ ( ( ( R ∩ B ) = ∅ ) ∧ ( ∀ u : ( Finset ( ( Fin 2 ) → ℝ ) ) , ( ∀ ( _ : ( u ⊆ ( R ∪ B ) ) ) , ∀ ( _ : ( ( Finset.card u ) = 3 ) ) , ( ¬ ( Collinear ℝ ( SetLike.coe u ) ) ) ) ) ) ) ) ) , ∀ ( w : ( ( ( ( Fin 2 ) → ℝ ) × ( ( Fin 2 ) → ℝ ) ) → ℝ → ( Fin 2 ) → ℝ ) ) , ∀ ( _ : @Eq ( ( ( ( Fin 2 ) → ℝ ) × ( ( Fin 2 ) → ℝ ) ) → ℝ → ( Fin 2 ) → ℝ ) w ( fun p => ( match p with | ( P , Q ) => ( fun x => ( fun i => ( ( x * ( P i ) ) + ( ( 1 - x ) * ( Q i ) ) ) ) ) ) ) ) , PutnamBench.putnam_1979_a4_solution ↔ ( ∀ ( R B : ( Finset ( ( Fin 2 ) → ℝ ) ) ) , ∀ ( _ : ( A ( R , B ) ) ) , ( ∃ v : ( Finset ( ( ( Fin 2 ) → ℝ ) × ( ( Fin 2 ) → ℝ ) ) ) , ( ∀ L ∈ v , ∀ M ∈ v , ∀ ( _ : ( L ≠ M ) ) , ∀ x ∈ ( Set.Icc ( 0 : ℝ ) 1 ) , ∀ y ∈ ( Set.Icc ( 0 : ℝ ) 1 ) , ( ( Real.sqrt ( ( ( ( w ( ( Prod.fst L ) , ( Prod.snd L ) ) x 0 ) - ( w ( ( Prod.fst M ) , ( Prod.snd M ) ) y 0 ) ) ^ 2 ) + ( ( ( w ( ( Prod.fst L ) , ( Prod.snd L ) ) x 1 ) - ( w ( ( Prod.fst M ) , ( Prod.snd M ) ) y 1 ) ) ^ 2 ) ) ) ≠ 0 ) ) ∧ ( ( ( ( Finset.card v ) = ( Finset.card R ) ) ) ∧ ( ∀ L ∈ v , ( ( ( Prod.fst L ) ∈ R ) ∧ ( ( Prod.snd L ) ∈ B ) ) ) ) ) )
```

### `putnam_1979_a5` · `PutnamBench.putnam_1979_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( ℝ → ℕ → ℤ ) ) , ∀ ( _ : @Eq ( ℝ → ℕ → ℤ ) S ( fun x n => ( Int.floor ( n * x ) ) ) ) , ∀ ( P : ( ∀ ( x : ℝ ) , Prop ) ) , ∀ ( _ : ∀ ( x : ℝ ) , ( ( P x ) ↔ ( ( ( ( ( x ^ 3 ) - ( 10 * ( x ^ 2 ) ) ) + ( 29 * x ) ) - 25 ) = 0 ) ) ) , ( ∃ α β : ℝ , ( ( α ≠ β ) ) ∧ ( ( ( P α ) ) ∧ ( ( ( P β ) ) ∧ ( ∀ ( n : ℕ ) , ( ∃ m : ℤ , ( ( m > n ) ) ∧ ( ( ∃ c d : ℕ , ( ( ( S α c ) = m ) ∧ ( ( S β d ) = m ) ) ) ) ) ) ) ) )
```

### `putnam_1979_a6` · `PutnamBench.putnam_1979_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , let K := ( Finset.range n ) ; ∀ ( p : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ i ∈ K , ( ( p i ) ∈ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) ) , ( ∃ x : ℝ , ( ( x ∈ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) ∧ ( ( ( ∀ i ∈ K , ( x ≠ ( p i ) ) ) ) ∧ ( ( ( ∑ i ∈ K , ( 1 / ( abs ( x - ( p i ) ) ) ) ) ≤ ( ( 8 * n ) * ( ∑ i ∈ K , ( 1 / ( ( 2 * ( i : ℝ ) ) + 1 ) ) ) ) ) ) ) )
```

Grammar regression for Decade1970A: 4998/4998 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## Decade1970B

SHA-256 of the checked page: `ec2d6f6de4670ba331d2b253870886a95ac0f658c75e98079a889dd05e6305c2`
SHA-256 of the Lean files that declare its statements: `7365fb683604d40a060acdeaaa4ed5d04cec42637cad25fa6dc7c3e764fd8583`

### `putnam_1970_b1` · `PutnamBench.putnam_1970_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( Filter.Tendsto ( fun ( n : ℤ ) => ( ( 1 / ( n ^ 4 ) ) * ( ∏ i ∈ Finset.Icc 1 ( 2 * n ) , ( ( ( ( n : ℝ ) ^ 2 ) + ( i ^ 2 ) ) ^ ( 1 / ( n : ℝ ) ) ) ) ) ) Filter.atTop ( nhds PutnamBench.putnam_1970_b1_solution ) )
```

### `putnam_1970_b2` · `PutnamBench.putnam_1970_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( T : ℝ ) , ∀ ( H : ( Polynomial ℝ ) ) , ∀ ( _ : ( T > 0 ) ) , ∀ ( _ : ( ( Polynomial.degree H ) ≤ 3 ) ) , ( ( ( ( H ( ( - T ) / ( Real.sqrt 3 ) ) ) + ( H ( T / ( Real.sqrt 3 ) ) ) ) / 2 ) = ( Calculus.averageOver ( Set.Icc ( ( - T ) : ℝ ) T ) ( fun t => ( H t ) ) ) )
```

### `putnam_1970_b3` · `PutnamBench.putnam_1970_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Set ( ℝ × ℝ ) ) ) , ∀ ( a b : ℝ ) , ∀ ( _ : ( a < b ) ) , ∀ ( _ : ( ∀ s ∈ S , ( ( a < ( Prod.fst s ) ) ∧ ( ( Prod.fst s ) < b ) ) ) ) , ∀ ( _ : ( _root_.IsClosed S ) ) , ( _root_.IsClosed { y : ℝ | ( ∃ x : ℝ , ( ( x , y ) ∈ S ) ) } )
```

### `putnam_1970_b4` · `PutnamBench.putnam_1970_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ( ℝ → ℝ ) ) , ∀ ( _ : ( ( DifferentiableOn ℝ x ( Set.Icc ( 0 : ℝ ) 1 ) ) ∧ ( DifferentiableOn ℝ ( deriv ( x : ℝ → _ ) ) ( Set.Icc ( 0 : ℝ ) 1 ) ) ) ) , ∀ ( _ : ( ( ( x 1 ) - ( x 0 ) ) = 1 ) ) , ∀ ( _ : ( ( ( ( deriv ( x : ℝ → _ ) ) 0 ) = 0 ) ∧ ( ( ( deriv ( x : ℝ → _ ) ) 1 ) = 0 ) ) ) , ∀ ( _ : ( ∀ ( t : ℝ ) , ( ( 0 < t ) ∧ ( t < 1 ) ) → ( ( abs ( ( deriv ( x : ℝ → _ ) ) t ) ) ≤ ( 3 / 2 ) ) ) ) , ( ∃ t ∈ ( Set.Icc ( 0 : ℝ ) 1 ) , ( ( abs ( ( deriv ( ( deriv ( x : ℝ → _ ) ) : ℝ → _ ) ) t ) ) ≥ ( 9 / 2 ) ) )
```

### `putnam_1970_b5` · `PutnamBench.putnam_1970_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( u : ( ℤ → ( ℝ → ℝ ) ) ) , ∀ ( _ : @Eq ( ℤ → ( ℝ → ℝ ) ) u ( fun n x => ( if ir_h : ( x ≤ ( - n ) ) then ( - n ) else ( if ir_h : ( ( ( - n ) < x ) ∧ ( x ≤ n ) ) then x else n ) ) ) ) , ∀ ( F : ( ℝ → ℝ ) ) , ( _root_.Continuous F ) ↔ ( ∀ ( n : ℕ ) , ( _root_.Continuous ( ( u n ) ∘ F ) ) )
```

### `putnam_1970_b6` · `PutnamBench.putnam_1970_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( L : ( ( ZMod 4 ) → ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ∀ ( S : _ ) , ∀ ( _ : S = { w : ( EuclideanSpace ℝ ( Fin 2 ) ) | ( ∃ i : ( ZMod 4 ) , ( ( L i ) = w ) ) } ) , ∀ ( _ : ( ( Set.ncard S = 4 ) ∧ ( ∀ ( s : Set _ ) , ( s ⊆ S ) → ( ∀ ( _ : ( Set.ncard s = 3 ) ) , ( ¬ ( Collinear ℝ s ) ) ) ) ) ) , ∀ ( _ : ( ( ( Dist.dist ( L 0 ) ( L 1 ) ) > 0 ) ∧ ( ( ( Dist.dist ( L 1 ) ( L 2 ) ) > 0 ) ∧ ( ( ( Dist.dist ( L 2 ) ( L 3 ) ) > 0 ) ∧ ( ( Dist.dist ( L 3 ) ( L 0 ) ) > 0 ) ) ) ) ) , ∀ ( _ : ( ∀ i : ( ZMod 4 ) , ( ( ( segment ℝ ( L i ) ( L ( i + 1 ) ) ) ∩ ( _root_.interior ( convexHull ℝ S ) ) ) = ∅ ) ) ) , ∀ ( _ : ( ∃ O : ( EuclideanSpace ℝ ( Fin 2 ) ) , ∃ r : ℝ , ( ( O ∈ ( convexHull ℝ S ) ) ∧ ( ( r > 0 ) ∧ ( ∀ i : ( ZMod 4 ) , ( ExistsUnique ( fun ( I : ( EuclideanSpace ℝ ( Fin 2 ) ) ) => ( ( Collinear ℝ { I , ( L i ) , ( L ( i + 1 ) ) } ) ∧ ( ( Dist.dist O I ) = r ) ) ) ) ) ) ) ) ) , ∀ ( _ : ( ( Calculus.area ( convexHull ℝ S ) ) = ( Real.sqrt ( ( ( ( Dist.dist ( L 0 ) ( L 1 ) ) * ( Dist.dist ( L 1 ) ( L 2 ) ) ) * ( Dist.dist ( L 2 ) ( L 3 ) ) ) * ( Dist.dist ( L 3 ) ( L 0 ) ) ) ) ) ) , ( EuclideanGeometry.Cospherical S )
```

### `putnam_1971_b1` · `PutnamBench.putnam_1971_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : Type _ ) , ∀ ( «∗» : ( Mul S ) ) , ∀ ( _ : ( ∀ x : S , ( ( Calculus.star x x ) = x ) ) ) , ∀ ( _ : ( ∀ ( x y z : S ) , ( ( Calculus.star ( Calculus.star x y ) z ) = ( Calculus.star ( Calculus.star y z ) x ) ) ) ) , ( ( ∀ ( x y z : S ) , ( ( Calculus.star ( Calculus.star x y ) z ) = ( Calculus.star x ( Calculus.star y z ) ) ) ) ) ∧ ( ( ∀ ( x y : S ) , ( ( Calculus.star x y ) = ( Calculus.star y x ) ) ) )
```

### `putnam_1971_b2` · `PutnamBench.putnam_1971_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Set ℝ ) ) , ∀ ( _ : @Eq ( Set ℝ ) S ( ( ( Set.univ : Set ℝ ) \ { 0 , 1 } ) ) ) , ∀ ( P : ( ∀ ( F : ( ℝ → ℝ ) ) , Prop ) ) , ∀ ( _ : P = ( fun ( F : ( ℝ → ℝ ) ) => ( ∀ x ∈ S , ( ( ( F x ) + ( F ( ( x - 1 ) / x ) ) ) = ( 1 + x ) ) ) ) ) , ( ( ∀ F ∈ PutnamBench.putnam_1971_b2_solution , ( P F ) ) ) ∧ ( ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( P f ) ) , ( ∃ F : ( ℝ → ℝ ) , ( ( F ∈ PutnamBench.putnam_1971_b2_solution ) ) ∧ ( ( ∀ x ∈ S , ( ( f x ) = ( F x ) ) ) ) ) )
```

### `putnam_1971_b3` · `PutnamBench.putnam_1971_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( T : ℝ ) , ∀ ( _ : ( T > 0 ) ) , ( ( Calculus.vol { t : ℝ | ( ( t ≥ T ) ∧ ( ( Nat.floor t ) = ( 2 * ( Nat.floor ( t - T ) ) ) ) ) } ) = 1 )
```

### `putnam_1971_b6` · `PutnamBench.putnam_1971_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( δ : ( ℤ → ℤ ) ) , ∀ ( _ : @Eq ( ℤ → ℤ ) δ ( fun n => ( SupSet.sSup { t : ℤ | ( ( _root_.Odd t ) ∧ ( t ∣ n ) ) } ) ) ) , ∀ ( x : ℤ ) , ∀ ( _ : ( x > 0 ) ) , ( ( abs ( ( ∑ i ∈ Finset.Icc 1 x , ( ( ( δ i ) : ℚ ) / i ) ) - ( ( 2 * x ) / 3 ) ) ) < 1 )
```

### `putnam_1972_b1` · `PutnamBench.putnam_1972_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( ℝ → ℝ ) ) , ∀ ( _ : @Eq ( ℝ → ℝ ) S ( fun x => ( ∑' ( n : ℕ ) , ( ( ( ( x ^ n ) * ( ( x - 1 ) ^ ( 2 * n ) ) ) / ( Nat.factorial n ) ) : ℝ ) ) ) ) , ∀ ( p : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∃ a : ℝ , ( ( a > 0 ) ∧ ( ∀ x ∈ ( Metric.ball 0 a ) , ( ( ∑' ( n : ℕ ) , ( ( ( p n ) * ( x ^ n ) ) : ℝ ) ) = ( S x ) ) ) ) ) ) , ( ¬ ( ∃ n : ℕ , ( ( ( p n ) = 0 ) ∧ ( ( ( p ( n + 1 ) ) = 0 ) ∧ ( ( p ( n + 2 ) ) = 0 ) ) ) ) )
```

### `putnam_1972_b2` · `PutnamBench.putnam_1972_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( s v : ℝ ) , ∀ ( _ : ( s > 0 ) ) , ∀ ( _ : ( v > 0 ) ) , ∀ ( valid : ( ∀ ( t : ℝ ) ( x : ( ℝ → ℝ ) ) , Prop ) ) , ∀ ( _ : ∀ ( t : ℝ ) ( x : ( ℝ → ℝ ) ) , ( ( valid t x ) ↔ ( ( DifferentiableOn ℝ x ( Set.Icc ( 0 : ℝ ) t ) ) ∧ ( ( DifferentiableOn ℝ ( deriv ( x : ℝ → _ ) ) ( Set.Icc ( 0 : ℝ ) t ) ) ∧ ( ( _root_.AntitoneOn ( deriv ( ( deriv ( x : ℝ → _ ) ) : ℝ → _ ) ) ( Set.Icc ( 0 : ℝ ) t ) ) ∧ ( ( ( ( deriv ( x : ℝ → _ ) ) 0 ) = 0 ) ∧ ( ( ( ( deriv ( x : ℝ → _ ) ) t ) = v ) ∧ ( ( ( x t ) - ( x 0 ) ) = s ) ) ) ) ) ) ) ) , ( IsGreatest { t : ℝ | ( ∃ x : ( ℝ → ℝ ) , ( valid t x ) ) } ( PutnamBench.putnam_1972_b2_solution s v ) )
```

### `putnam_1972_b3` · `PutnamBench.putnam_1972_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( G : Type _ ) [ _root_.Group G ] , ∀ ( A B : G ) , ∀ ( _ : ( ( ( ( A * B ) * A ) = ( ( B * ( A ^ 2 ) ) * B ) ) ∧ ( ( ( A ^ 3 ) = 1 ) ∧ ( ∃ n : ℤ , ( ( n > 0 ) ∧ ( ( B ^ ( ( 2 * n ) - 1 ) ) = 1 ) ) ) ) ) ) , ( B = 1 )
```

### `putnam_1972_b4` · `PutnamBench.putnam_1972_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 1 ) ) , ∀ ( vars : ( ℤ → ℤ → ℤ → ( ( Fin 3 ) → ℤ ) ) ) , ∀ ( _ : @Eq ( ℤ → ℤ → ℤ → ( ( Fin 3 ) → ℤ ) ) vars ( fun a b c i => ( if ir_h : ( i = 0 ) then a else ( if ir_h : ( i = 1 ) then b else c ) ) ) ) , depends_only% [ n , vars ] ( ∃ P : ( MvPolynomial ( Fin 3 ) ℤ ) , ∀ ( x : ℤ ) , ( x = ( P ( vars ( x ^ n ) ( x ^ ( n + 1 ) ) ( x + ( x ^ ( n + 2 ) ) ) ) ) ) )
```

### `putnam_1972_b5` · `PutnamBench.putnam_1972_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A B C D : ( EuclideanSpace ℝ ( Fin 3 ) ) ) , ∀ ( _ : ( ¬ ( _root_.Coplanar ℝ { A , B , C , D } ) ) ) , ∀ ( _ : ( ( ( EuclideanGeometry.angle A B C ) = ( EuclideanGeometry.angle C D A ) ) ∧ ( ( EuclideanGeometry.angle B C D ) = ( EuclideanGeometry.angle D A B ) ) ) ) , ( ( ( Dist.dist A B ) = ( Dist.dist C D ) ) ∧ ( ( Dist.dist B C ) = ( Dist.dist D A ) ) )
```

### `putnam_1972_b6` · `PutnamBench.putnam_1972_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k : ℕ ) , ∀ ( _ : ( k ≥ 1 ) ) , ∀ ( n : ( ( Fin k ) → ℤ ) ) , ∀ ( _ : ( ∀ i : ( Fin k ) , ( ( n i ) > 0 ) ) ) , ∀ ( _ : ( ∀ ( i j : ( Fin k ) ) , ( ∀ ( _ : ( i < j ) ) , ( ( n i ) < ( n j ) ) ) ) ) , ∀ ( zpoly : ( ℂ → ℂ ) ) , ∀ ( _ : @Eq ( ℂ → ℂ ) zpoly ( fun z => ( 1 + ( ∑ ( i : Fin k ) , ( z ^ ( n i ) ) ) ) ) ) , ∀ z ∈ ( Metric.ball 0 ( ( ( Real.sqrt 5 ) - 1 ) / 2 ) ) , ( ( zpoly z ) ≠ 0 )
```

### `putnam_1973_b1` · `PutnamBench.putnam_1973_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( a : ( ( ↥ ( Finset.Icc 1 ( ( 2 * n ) + 1 ) ) ) → ℤ ) ) , ∀ ( _ : ( ∀ S : ( Finset ( ↥ ( Finset.Icc 1 ( ( 2 * n ) + 1 ) ) ) ) , ( ∀ ( _ : ( ( Finset.card S ) = ( 2 * n ) ) ) , ( ∃ T : ( Finset ( ↥ ( Finset.Icc 1 ( ( 2 * n ) + 1 ) ) ) ) , ( ( T ⊆ S ) ∧ ( ( ( Finset.card T ) = n ) ∧ ( ( ∑ i ∈ T , ( a i ) ) = ( ∑ i ∈ ( S \ T ) , ( a i ) ) ) ) ) ) ) ) ) , ∀ ( i j : ( ↥ ( Finset.Icc 1 ( ( 2 * n ) + 1 ) ) ) ) , ( ( a i ) = ( a j ) )
```

### `putnam_1973_b2` · `PutnamBench.putnam_1973_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( z : ℂ ) , ∀ ( _ : ( ∃ q1 q2 : ℚ , ( ( ( Complex.re z ) = q1 ) ∧ ( ( Complex.im z ) = q2 ) ) ) ) , ∀ ( _ : ( ( Norm.norm z ) = 1 ) ) , ∀ ( n : ℤ ) , ( ∃ q : ℚ , ( ( Norm.norm ( ( z ^ ( 2 * n ) ) - 1 ) ) = q ) )
```

### `putnam_1973_b3` · `PutnamBench.putnam_1973_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ℕ ) , ∀ ( _ : ( p > 1 ) ) , ∀ ( _ : ( ∀ ( x : ℕ ) , ( ( 0 ≤ x ) ∧ ( x < p ) ) → ( Nat.Prime ( ( IRStatement.natSub ( x ^ 2 ) x ) + p ) ) ) ) , ( ExistsUnique ( fun ( ( a , b , c ) : ( ℤ × ( ℤ × ℤ )) ) => ( ( ( ( b ^ 2 ) - ( ( 4 * a ) * c ) ) = ( 1 - ( 4 * p ) ) ) ∧ ( ( 0 < a ) ∧ ( a ≤ c ) ∧ ( ( ( - a ) ≤ b ) ∧ ( b < a ) ) ) ) ) )
```

### `putnam_1973_b4` · `PutnamBench.putnam_1973_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( hprop : ( ∀ ( g : ( ℝ → ℝ ) ) , Prop ) ) , ∀ ( _ : hprop = ( fun ( g : ( ℝ → ℝ ) ) => ( ( ContDiff ℝ 1 g ) ∧ ( ( ∀ x : ℝ , ( ( 0 < ( ( deriv ( g : ℝ → _ ) ) x ) ) ∧ ( ( ( deriv ( g : ℝ → _ ) ) x ) ≤ 1 ) ) ) ∧ ( ( g 0 ) = 0 ) ) ) ) ) , ∀ ( _ : ( hprop f ) ) , ( ( ( ( ( Calculus.integralOver ( Set.Icc ( 0 : ℝ ) 1 ) ( fun x => ( f x ) ) ) ^ 2 ) ≥ ( Calculus.integralOver ( Set.Icc ( 0 : ℝ ) 1 ) ( fun x => ( ( f x ) ^ 3 ) ) ) ) ) ∧ ( ( hprop PutnamBench.putnam_1973_b4_solution ) ) ∧ ( ( ( ( Calculus.integralOver ( Set.Icc ( 0 : ℝ ) 1 ) ( fun x => ( PutnamBench.putnam_1973_b4_solution x ) ) ) ^ 2 ) = ( Calculus.integralOver ( Set.Icc ( 0 : ℝ ) 1 ) ( fun x => ( ( PutnamBench.putnam_1973_b4_solution x ) ^ 3 ) ) ) ) ) )
```

### `putnam_1974_b1` · `PutnamBench.putnam_1974_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( d : ( ( ( Fin ( 4 + 1 ) ) → ( EuclideanSpace ℝ ( Fin 2 ) ) ) → ℝ ) ) , ∀ ( _ : ( ∀ p : ( ( Fin ( 4 + 1 ) ) → ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ( ( d p ) = ( ∑ ( s : ( ( Fin ( 4 + 1 ) ) × ( Fin ( 4 + 1 ) ) ) ) , ( match s with | ( i , j ) => ( if ir_h : ( i < j ) then ( Dist.dist ( p i ) ( p j ) ) else 0 ) ) ) ) ) ) , ∀ ( p : ( ( Fin ( 4 + 1 ) ) → ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ∀ ( _ : ( ∀ i : ( Fin ( 4 + 1 ) ) , ( ( Norm.norm ( p i ) ) = 1 ) ) ) , ( ( ( d p ) = ( SupSet.sSup { r : ℝ | ( ∃ q : ( ( Fin ( 4 + 1 ) ) → ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∃ ( _ : ( ∀ i : ( Fin ( 4 + 1 ) ) , ( ( Norm.norm ( q i ) ) = 1 ) ) ) , ( ( d q ) = r ) ) } ) ) ↔ ( PutnamBench.putnam_1974_b1_solution p ) )
```

### `putnam_1974_b2` · `PutnamBench.putnam_1974_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( y : ( ℝ → ℝ ) ) , ∀ ( _ : ( ContDiff ℝ 1 y ) ) , ∀ ( _ : ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( ( ( ( deriv ( y : ℝ → _ ) ) x ) ^ 2 ) + ( ( y x ) ^ 3 ) ) : ℝ ) ) Filter.atTop ( nhds 0 ) ) ) , ( ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( y x ) : ℝ ) ) Filter.atTop ( nhds 0 ) ) ∧ ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( ( deriv ( y : ℝ → _ ) ) x ) : ℝ ) ) Filter.atTop ( nhds 0 ) ) )
```

### `putnam_1974_b3` · `PutnamBench.putnam_1974_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( α : ℝ ) , ∀ ( _ : ( ( Real.cos ( Real.pi * α ) ) = ( 1 / 3 ) ) ) , ( _root_.Irrational α )
```

### `putnam_1974_b4` · `PutnamBench.putnam_1974_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ( ℝ × ℝ ) → ℝ ) ) , ∀ ( _ : ( ∀ y : ℝ , ( _root_.Continuous ( fun x => ( f ( x , y ) ) ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( _root_.Continuous ( fun y => ( f ( x , y ) ) ) ) ) ) , ( ∃ g : ( ℕ → ( ( ℝ × ℝ ) → ℝ ) ) , ( ( ∀ n : ℕ , ( _root_.Continuous ( g n ) ) ) ) ∧ ( ( ∀ ( x y : ℝ ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( g n ( x , y ) ) : ℝ ) ) Filter.atTop ( nhds ( f ( x , y ) ) ) ) ) ) )
```

### `putnam_1974_b5` · `PutnamBench.putnam_1974_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 0 ) ) , ( ( ∑ i ∈ Finset.Icc 0 n , ( ( ( n : ℝ ) ^ i ) / ( Nat.factorial i ) ) ) > ( ( Real.exp n ) / 2 ) )
```

### `putnam_1974_b6` · `PutnamBench.putnam_1974_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℤ ) , ∀ ( _ : @Eq ℤ n ( 1000 ) ) , ∀ ( count0 count1 count2 : ℕ ) , ∀ ( _ : ( count0 = ( Set.ncard { S : ( Finset ℤ ) | ( ( S ⊆ ( Finset.Icc 1 n ) ) ∧ ( Nat.ModEq 3 ( Finset.card S ) 0 ) ) } ) ) ) , ∀ ( _ : ( count1 = ( Set.ncard { S : ( Finset ℤ ) | ( ( S ⊆ ( Finset.Icc 1 n ) ) ∧ ( Nat.ModEq 3 ( Finset.card S ) 1 ) ) } ) ) ) , ∀ ( _ : ( count2 = ( Set.ncard { S : ( Finset ℤ ) | ( ( S ⊆ ( Finset.Icc 1 n ) ) ∧ ( Nat.ModEq 3 ( Finset.card S ) 2 ) ) } ) ) ) , ( ( count0 , count1 , count2 ) = PutnamBench.putnam_1974_b6_solution )
```

### `putnam_1975_b1` · `PutnamBench.putnam_1975_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( H : _ ) , ∀ ( _ : H = { ( x , y ) : ( ℤ × ℤ ) | ( ∃ u v w : ℤ , ( ( x , y ) = ( ( ( ( u * 3 ) + ( v * 4 ) ) + ( w * 5 ) ) , ( ( ( u * 8 ) + ( v * ( - 1 ) ) ) + ( w * 4 ) ) ) ) ) } ) , ( ( ∃ b : ℤ , ( H = { ( x , y ) : ( ℤ × ℤ ) | ( ∃ u v : ℤ , ( ( x , y ) = ( u , ( ( u * b ) + ( v * PutnamBench.putnam_1975_b1_solution ) ) ) ) ) } ) ) ) ∧ ( ( PutnamBench.putnam_1975_b1_solution > 0 ) )
```

### `putnam_1975_b2` · `PutnamBench.putnam_1975_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( slab : ( ( ( Fin 3 ) → ℝ ) → ℝ → ℝ → ( Set ( ( Fin 3 ) → ℝ ) ) ) ) , ∀ ( _ : @Eq ( ( ( Fin 3 ) → ℝ ) → ℝ → ℝ → ( Set ( ( Fin 3 ) → ℝ ) ) ) slab ( fun normal offset thickness => { x : ( ( Fin 3 ) → ℝ ) | ( ( offset < ( _root_.dotProduct normal x ) ) ∧ ( ( _root_.dotProduct normal x ) < ( offset + thickness ) ) ) } ) ) , ∀ ( normals : ( ℕ → ( ( Fin 3 ) → ℝ ) ) ) , ∀ ( offsets d : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ i : ℕ , ( ( Norm.norm ( normals i ) ) = 1 ) ) ) , ∀ ( _ : ( ∀ i : ℕ , ( ( d i ) > 0 ) ) ) , ∀ ( _ : ( ∃ C : ℝ , ( Filter.Tendsto ( fun ( i : ℕ ) => ( ( ∑ j ∈ Finset.range i , ( d j ) ) : ℝ ) ) Filter.atTop ( nhds C ) ) ) ) , ( ( Set.univ : Set ( ( Fin 3 ) → ℝ ) ) ≠ ( ⋃ ( i : ℕ ) , ( slab ( normals i ) ( offsets i ) ( d i ) ) ) )
```

### `putnam_1975_b3` · `PutnamBench.putnam_1975_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k : ℕ ) , ∀ ( _ : ( k > 0 ) ) , let K := ( PutnamBench.putnam_1975_b3_solution k ) ; ( ∀ ( a : ( _root_.Multiset ℝ ) ) , ∀ ( _ : ( ( ∀ i ∈ a , ( i > 0 ) ) ∧ ( ( Multiset.card a ) ≥ k ) ) ) , ( ( ( Multiset.esymm a k ) / ( ( Multiset.esymm a 1 ) ^ k ) ) ≤ K ) ) ∧ ( ∀ ( M : ℝ ) , ∀ ( _ : ( M < K ) ) , ( ∃ a : ( _root_.Multiset ℝ ) , ( ( ∀ i ∈ a , ( i > 0 ) ) ) ∧ ( ( ( ( Multiset.card a ) ≥ k ) ) ∧ ( ( ( ( Multiset.esymm a k ) / ( ( Multiset.esymm a 1 ) ^ k ) ) > M ) ) ) ) )
```

### `putnam_1975_b4` · `PutnamBench.putnam_1975_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( ∀ ( _ : ( ℝ × ℝ ) ) , Prop ) ) , ∀ ( _ : P = ( fun ( ( x , y ) : ( ℝ × ℝ ) ) => ( ( ( x ^ 2 ) + ( y ^ 2 ) ) = 1 ) ) ) , ( ( ∃ B : ( Set ( ℝ × ℝ ) ) , ( ( B ⊆ ( _root_.setOf P ) ) ) ∧ ( ( ( _root_.IsClosed B ) ) ∧ ( ∀ ( x y : ℝ ) , ∀ ( _ : ( P ( x , y ) ) ) , ( Xor' ( ( x , y ) ∈ B ) ( ( ( - x ) , ( - y ) ) ∈ B ) ) ) ) ) ) ↔ PutnamBench.putnam_1975_b4_solution
```

### `putnam_1975_b5` · `PutnamBench.putnam_1975_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( e : ℝ ) , ∀ ( _ : @Eq ℝ e ( ( Real.exp 1 ) ) ) , ∀ ( f : ( ℕ → ( ℝ → ℝ ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f 0 x ) = ( e ^ x ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ∀ x : ℝ , ( ( f ( n + 1 ) x ) = ( x * ( ( deriv ( ( f n ) : ℝ → _ ) ) x ) ) ) ) ) ) , ( ( ∑' ( n : ℕ ) , ( ( ( f n 1 ) / ( Nat.factorial n ) ) : ℝ ) ) = ( e ^ e ) )
```

### `putnam_1975_b6` · `PutnamBench.putnam_1975_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( s : ( ℕ → ℝ ) ) , ∀ ( _ : @Eq ( ℕ → ℝ ) s ( fun n => ( ∑ i ∈ Finset.Icc 1 n , ( 1 / i ) ) ) ) , ( ∀ ( n : ℕ ) , ∀ ( _ : ( n > 1 ) ) , ( ( n * ( ( n + 1 ) ^ ( 1 / ( n : ℝ ) ) ) ) < ( n + ( s n ) ) ) ) ∧ ( ∀ ( n : ℕ ) , ∀ ( _ : ( n > 2 ) ) , ( ( ( n - 1 ) * ( n ^ ( ( - 1 ) / ( ( n : ℝ ) - 1 ) ) ) ) < ( n - ( s n ) ) ) )
```

### `putnam_1976_b2` · `PutnamBench.putnam_1976_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( G : Type _ ) [ _root_.Group G ] , ∀ ( A B : G ) , ∀ ( word : ( ( List ( ℤ × ℤ ) ) → G ) ) , ∀ ( _ : @Eq ( ( List ( ℤ × ℤ ) ) → G ) word ( fun w => ( List.prod ( List.map ( fun t => ( ( A ^ ( Prod.fst t ) ) * ( B ^ ( Prod.snd t ) ) ) ) w ) ) ) ) , ∀ ( _ : ( ∀ g : G , ( ∃ w : ( List ( ℤ × ℤ ) ) , ( g = ( word w ) ) ) ) ) , ∀ ( _ : ( ( ( A ^ 4 ) = 1 ) ∧ ( ( A ^ 2 ) ≠ 1 ) ) ) , ∀ ( _ : ( ( ( B ^ 7 ) = 1 ) ∧ ( B ≠ 1 ) ) ) , ∀ ( _ : ( ( ( ( A * B ) * ( A ^ ( - ( 1 : ℤ ) ) ) ) * B ) = 1 ) ) , ∀ ( S : _ ) , ∀ ( _ : S = { g : G | ( ∃ C : G , ( ( C ^ 2 ) = g ) ) } ) , ( ( ( Set.ncard S ) = ( Prod.fst PutnamBench.putnam_1976_b2_solution ) ) ∧ ( S = { g : G | ( ∃ w ∈ ( Prod.snd PutnamBench.putnam_1976_b2_solution ) , ( ( word w ) = g ) ) } ) )
```

### `putnam_1976_b3` · `PutnamBench.putnam_1976_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( «Ω» : Type _ ) [ _root_.MeasurableSpace «Ω» ] , ∀ ( «μ» : ( MeasureTheory.Measure «Ω» ) ) , ∀ [ MeasureTheory.IsProbabilityMeasure «μ» ] , ∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 1 ) ) , ∀ ( a : ℝ ) , ∀ ( _ : ( ( 0 ≤ a ) ∧ ( a < ( 1 / 4 ) ) ) ) , ∀ ( u : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( ( u 0 ) = 1 ) ∧ ( ( u 1 ) = ( 1 - a ) ) ) ) , ∀ ( _ : ( ∀ ( k : ℕ ) , 1 ≤ k → ( ( u ( k + 1 ) ) = ( ( u k ) - ( a * ( u ( IRStatement.natSub k 1 ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ k : ℕ , ( ( u k ) > 0 ) ) ) , ∀ ( A : ( ( Fin n ) → ( Set «Ω» ) ) ) , ∀ ( _ : ( ∀ i : ( Fin n ) , ( _root_.MeasurableSet ( A i ) ) ) ) , ∀ ( _ : ( ∀ i : ( Fin n ) , ( ( «μ» ( A i ) ) ≥ ( ENNReal.ofReal ( 1 - a ) ) ) ) ) , ∀ ( _ : ( ∀ i : ( Fin n ) , ( ProbabilityTheory.Indep ( MeasurableSpace.generateFrom ( { ( A i ) } ) ) ( MeasurableSpace.generateFrom ( Set.image A { j : ( Fin n ) | ( ( j : ℤ ) < ( ( i - 1 ) : ℤ ) ) } ) ) «μ» ) ) ) , ( ( «μ» ( ⋂ ( i : ( Fin n ) ) , ( A i ) ) ) ≥ ( ENNReal.ofReal ( u n ) ) )
```

### `putnam_1976_b5` · `PutnamBench.putnam_1976_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ( ( ∑ k ∈ Finset.range ( n + 1 ) , ( ( ( ( ( - 1 ) ^ k ) * ( Nat.choose n k ) ) : ( Polynomial ℤ ) ) * ( ( Calculus.HasVariable.x - k ) ^ n ) ) ) = ( PutnamBench.putnam_1976_b5_solution n ) )
```

### `putnam_1976_b6` · `PutnamBench.putnam_1976_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( «σ» : ( ℕ → ℤ ) ) , ∀ ( _ : @Eq ( ℕ → ℤ ) «σ» ( fun N => ( ∑ d ∈ ( Nat.divisors N ) , d ) ) ) , ∀ ( quasiperfect : ( ℕ → Prop ) ) , ∀ ( _ : ∀ ( N : ℕ ) , ( quasiperfect N ↔ ( ( «σ» N ) = ( ( 2 * N ) + 1 ) ) ) ) , ∀ ( N : ℕ ) , ∀ ( _ : ( quasiperfect N ) ) , ( ∃ m : ℤ , ( ( _root_.Odd m ) ∧ ( ( m ^ 2 ) = N ) ) )
```

### `putnam_1977_b1` · `PutnamBench.putnam_1977_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( Filter.Tendsto ( fun ( N : ℤ ) => ( ∏ n ∈ Finset.Icc 2 N , ( ( ( ( n : ℝ ) ^ 3 ) - 1 ) / ( ( n ^ 3 ) + 1 ) ) ) ) Filter.atTop ( nhds PutnamBench.putnam_1977_b1_solution ) )
```

### `putnam_1977_b3` · `PutnamBench.putnam_1977_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P balanced : ( ( ℝ × ( ℝ × ℝ )) → Prop ) ) , ∀ ( B : ( ( ℝ × ( ℝ × ℝ )) → ( ℝ × ( ℝ × ℝ )) ) ) , ∀ ( _ : ( P = ( fun ( ( a , b , c ) : ( ℝ × ( ℝ × ℝ )) ) => ( ( _root_.Irrational a ) ∧ ( ( _root_.Irrational b ) ∧ ( ( _root_.Irrational c ) ∧ ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ∧ ( ( ( a + b ) + c ) = 1 ) ) ) ) ) ) ) ) , ∀ ( _ : ( balanced = ( fun ( ( a , b , c ) : ( ℝ × ( ℝ × ℝ )) ) => ( ( a < ( 1 / 2 ) ) ∧ ( b < ( 1 / 2 ) ) ∧ ( c < ( 1 / 2 ) ) ) ) ) ) , ∀ ( _ : ( B = ( fun ( ( a , b , c ) : ( ℝ × ( ℝ × ℝ )) ) => ( ( if ir_h : ( a > ( 1 / 2 ) ) then ( ( 2 * a ) - 1 ) else ( 2 * a ) ) , ( if ir_h : ( b > ( 1 / 2 ) ) then ( ( 2 * b ) - 1 ) else ( 2 * b ) ) , ( if ir_h : ( c > ( 1 / 2 ) ) then ( ( 2 * c ) - 1 ) else ( 2 * c ) ) ) ) ) ) , ( ∀ ( t : ( ℝ × ( ℝ × ℝ )) ) , ∀ ( _ : ( P t ) ) , ( ∃ n : ℕ , ( balanced ( Nat.iterate B n t ) ) ) ) ↔ PutnamBench.putnam_1977_b3_solution
```

### `putnam_1977_b5` · `PutnamBench.putnam_1977_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 1 ) ) , ∀ ( a : ( ( Fin n ) → ℝ ) ) , ∀ ( A : ℝ ) , ∀ ( _ : ( ( A + ( ∑ ( i : Fin n ) , ( ( a i ) ^ 2 ) ) ) < ( ( 1 / ( n - 1 ) ) * ( ( ∑ ( i : Fin n ) , ( a i ) ) ^ 2 ) ) ) ) , ∀ ( i j : ( Fin n ) ) , ∀ ( _ : ( i < j ) ) , ( A < ( ( 2 * ( a i ) ) * ( a j ) ) )
```

### `putnam_1977_b6` · `PutnamBench.putnam_1977_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( G : Type _ ) [ _root_.Group G ] , ∀ ( H : ( _root_.Subgroup G ) ) , ∀ [ _root_.Finite ( ↥ H ) ] , ∀ ( h : ℕ ) , ∀ ( _ : @Eq ℕ h ( ( Nat.card H ) ) ) , ∀ ( a : G ) , ∀ ( _ : ( ∀ x : ( ↥ H ) , ( ( ( x * a ) ^ 3 ) = 1 ) ) ) , ∀ ( P : _ ) , ∀ ( _ : P = { g : G | ( ∃ xs : ( List ( ↥ H ) ) , ( ( ( List.length xs ) ≥ 1 ) ∧ ( g = ( List.prod ( List.map ( fun k => ( ( ↑ k ) * a ) ) xs ) ) ) ) ) } ) , ( ( Set.Finite P ) ∧ ( ( Set.ncard P ) ≤ ( 3 * ( h ^ 2 ) ) ) )
```

### `putnam_1978_b2` · `PutnamBench.putnam_1978_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( _root_.tsum ( fun ( i : PNat ) => ( _root_.tsum ( fun ( j : PNat ) => ( 1 / ( ( ( ( ( i : ℚ ) ^ 2 ) * j ) + ( ( 2 * i ) * j ) ) + ( i * ( j ^ 2 ) ) ) ) ) ( SummationFilter.unconditional PNat ) ) ) ( SummationFilter.unconditional PNat ) ) = PutnamBench.putnam_1978_b2_solution )
```

### `putnam_1978_b4` · `PutnamBench.putnam_1978_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( N : ℝ ) , ( ∃ a b c d : ℤ , ( ( a > N ) ∧ ( ( b > N ) ∧ ( ( c > N ) ∧ ( ( d > N ) ∧ ( ( ( ( ( a ^ 2 ) + ( b ^ 2 ) ) + ( c ^ 2 ) ) + ( d ^ 2 ) ) = ( ( ( ( ( a * b ) * c ) + ( ( a * b ) * d ) ) + ( ( a * c ) * d ) ) + ( ( b * c ) * d ) ) ) ) ) ) ) )
```

### `putnam_1978_b5` · `PutnamBench.putnam_1978_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : _ ) , ∀ ( _ : S = { p : ( Polynomial ℝ ) | ( ( ( Polynomial.degree p ) = 4 ) ∧ ( ∀ x ∈ ( Set.Icc ( ( - 1 ) : ℝ ) 1 ) , ( ( p x ) ∈ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) ) } ) , ( ( PutnamBench.putnam_1978_b5_solution ∈ S ) ) ∧ ( ( ∀ p ∈ S , ( ( Polynomial.coeff p 4 ) ≤ ( Polynomial.coeff PutnamBench.putnam_1978_b5_solution 4 ) ) ) )
```

### `putnam_1978_b6` · `PutnamBench.putnam_1978_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ( ℕ → ℝ ) ) ) , ∀ ( _ : ( ∀ ( i j : ℕ ) , ( ( a i j ) ∈ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) ) , ∀ ( m n : ℕ ) , ∀ ( _ : ( ( m > 0 ) ∧ ( n > 0 ) ) ) , ( ( ( ∑ i ∈ Finset.Icc 1 n , ( ∑ j ∈ Finset.Icc 1 ( m * i ) , ( ( a i j ) / i ) ) ) ^ 2 ) ≤ ( ( 2 * m ) * ( ∑ i ∈ Finset.Icc 1 n , ( ∑ j ∈ Finset.Icc 1 ( m * i ) , ( a i j ) ) ) ) )
```

### `putnam_1979_b2` · `PutnamBench.putnam_1979_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( 0 < a ) ∧ ( a < b ) ) ) , ( Filter.Tendsto ( fun ( t : ℝ ) => ( ( ( Calculus.integralOver ( Set.Icc ( 0 : ℝ ) 1 ) ( fun x => ( ( ( b * x ) + ( a * ( 1 - x ) ) ) ^ t ) ) ) ^ ( 1 / t ) ) : ℝ ) ) ( nhdsWithin 0 { t : ℝ | t ≠ 0 } ) ( nhds ( PutnamBench.putnam_1979_b2_solution ( a , b ) ) ) )
```

### `putnam_1979_b3` · `PutnamBench.putnam_1979_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( F : Type _ ) [ _root_.Field F ] [ Fintype F ] , ∀ ( n : ℕ ) , ∀ ( _ : @Eq ℕ n ( ( Fintype.card F ) ) ) , ∀ ( _ : ( _root_.Odd n ) ) , ∀ ( b c : F ) , ∀ ( p : ( Polynomial F ) ) , ∀ ( _ : ( ( p = ( ( ( Calculus.HasVariable.x ^ 2 ) + ( b * Calculus.HasVariable.x ) ) + c ) ) ∧ ( _root_.Irreducible p ) ) ) , ( ( Set.ncard { d : F | ( _root_.Irreducible ( p + d ) ) } ) = ( PutnamBench.putnam_1979_b3_solution n ) )
```

### `putnam_1979_b5` · `PutnamBench.putnam_1979_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( C : ( Set ( ℝ × ℝ ) ) ) , ∀ ( _ : ( ( _root_.IsClosed C ) ∧ ( ( Convex ℝ C ) ∧ ( ( 0 , 0 ) ∈ C ) ) ) ) , ∀ ( _ : ( ∀ ( a b : ℤ ) , ( ∀ ( _ : ( ( a ≠ 0 ) ∨ ( b ≠ 0 ) ) ) , ( ( ( a : ℝ ) , ( b : ℝ ) ) ∉ C ) ) ) ) , ∀ ( _ : ( ( ( Calculus.vol ( C ∩ { p : ( ℝ × ℝ ) | ( ( ( Prod.fst p ) ≥ 0 ) ∧ ( ( Prod.snd p ) ≥ 0 ) ) } ) ) = ( Calculus.vol ( C ∩ { p : ( ℝ × ℝ ) | ( ( ( Prod.fst p ) ≥ 0 ) ∧ ( ( Prod.snd p ) ≤ 0 ) ) } ) ) ) ∧ ( ( ( Calculus.vol ( C ∩ { p : ( ℝ × ℝ ) | ( ( ( Prod.fst p ) ≥ 0 ) ∧ ( ( Prod.snd p ) ≤ 0 ) ) } ) ) = ( Calculus.vol ( C ∩ { p : ( ℝ × ℝ ) | ( ( ( Prod.fst p ) ≤ 0 ) ∧ ( ( Prod.snd p ) ≥ 0 ) ) } ) ) ) ∧ ( ( Calculus.vol ( C ∩ { p : ( ℝ × ℝ ) | ( ( ( Prod.fst p ) ≤ 0 ) ∧ ( ( Prod.snd p ) ≥ 0 ) ) } ) ) = ( Calculus.vol ( C ∩ { p : ( ℝ × ℝ ) | ( ( ( Prod.fst p ) ≤ 0 ) ∧ ( ( Prod.snd p ) ≤ 0 ) ) } ) ) ) ) ) ) , ( ( Calculus.vol C ) ≤ 4 )
```

### `putnam_1979_b6` · `PutnamBench.putnam_1979_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( z : ( ( Fin n ) → ℂ ) ) , ( ( abs ( Complex.re ( ( ∑ ( i : Fin n ) , ( ( z i ) ^ 2 ) ) ^ ( ( 1 : ℂ ) / 2 ) ) ) ) ≤ ( ∑ ( i : Fin n ) , ( abs ( Complex.re ( z i ) ) ) ) )
```

Grammar regression for Decade1970B: 4795/4795 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## Decade1980A

SHA-256 of the checked page: `778f403cc6f68030a5c4d4dda2b459a2048c5039dd4e4012d8715a740080f6cd`
SHA-256 of the Lean files that declare its statements: `b6d0401007d16fda02157161bae3e8256dbf116872c6f9a5a98a90ce573062cc`

### `putnam_1980_a2` · `PutnamBench.putnam_1980_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( r s : ℕ ) , ∀ ( abcdlcm : ( ℕ → ( ℕ → ( ℕ → ℕ → Prop ) ) ) ) , ∀ ( _ : ( ( r > 0 ) ∧ ( s > 0 ) ) ) , ∀ ( _ : ( ∀ ( a b c d : ℕ ) , ( ( abcdlcm a b c d ) ↔ ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ∧ ( d > 0 ) ∧ ( ( ( ( 3 ^ r ) * ( 7 ^ s ) ) = ( Nat.lcm ( Nat.lcm a b ) c ) ) ∧ ( ( ( ( 3 ^ r ) * ( 7 ^ s ) ) = ( Nat.lcm ( Nat.lcm a b ) d ) ) ∧ ( ( ( ( 3 ^ r ) * ( 7 ^ s ) ) = ( Nat.lcm ( Nat.lcm a c ) d ) ) ∧ ( ( ( 3 ^ r ) * ( 7 ^ s ) ) = ( Nat.lcm ( Nat.lcm b c ) d ) ) ) ) ) ) ) ) ) , ( ( Set.encard { ( a , b , c , d ) : ( ℕ × ( ℕ × ( ℕ × ℕ ) )) | ( abcdlcm a b c d ) } ) = ( PutnamBench.putnam_1980_a2_solution r s ) )
```

### `putnam_1980_a3` · `PutnamBench.putnam_1980_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( Calculus.integralOver ( Set.Ioo ( 0 : ℝ ) ( Real.pi / 2 ) ) ( fun x => ( 1 / ( 1 + ( ( Real.tan x ) ^ ( Real.sqrt 2 ) ) ) ) ) ) = PutnamBench.putnam_1980_a3_solution )
```

### `putnam_1980_a4` · `PutnamBench.putnam_1980_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( abcvals : ( ∀ ( a b c : ℤ ) , Prop ) ) , ∀ ( _ : ∀ ( a b c : ℤ ) , ( ( abcvals a b c ) ↔ ( ( ¬ ( ( ( a = 0 ) ∧ ( ( b = 0 ) ∧ ( c = 0 ) ) ) ) ) ∧ ( ( ( abs a ) < 1000000 ) ∧ ( ( ( abs b ) < 1000000 ) ∧ ( ( abs c ) < 1000000 ) ) ) ) ) ) , ( ( ∃ a b c : ℤ , ( ( abcvals a b c ) ∧ ( ( abs ( ( a + ( b * ( Real.sqrt 2 ) ) ) + ( c * ( Real.sqrt 3 ) ) ) ) < ( 10 ^ ( - ( 11 : ℝ ) ) ) ) ) ) ) ∧ ( ∀ ( a b c : ℤ ) , ∀ ( _ : ( abcvals a b c ) ) , ( ( abs ( ( a + ( b * ( Real.sqrt ( 2 : ℝ ) ) ) ) + ( c * ( Real.sqrt ( 3 : ℝ ) ) ) ) ) > ( 10 ^ ( - ( 21 : ℝ ) ) ) ) )
```

### `putnam_1980_a5` · `PutnamBench.putnam_1980_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( Polynomial ℝ ) ) , ∀ ( _ : ( ( Polynomial.degree P ) > 0 ) ) , ( Set.Finite { x : ℝ | ( ( 0 = ( intervalIntegral ( fun ( t : ℝ ) => ( ( P t ) * ( Real.sin t ) ) ) 0 x MeasureTheory.volume ) ) ∧ ( 0 = ( intervalIntegral ( fun ( t : ℝ ) => ( ( P t ) * ( Real.cos t ) ) ) 0 x MeasureTheory.volume ) ) ) } )
```

### `putnam_1980_a6` · `PutnamBench.putnam_1980_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( C : _ ) , ∀ ( _ : C = { f : ( ℝ → ℝ ) | ( ( ContDiffOn ℝ 1 f ( Set.Icc ( 0 : ℝ ) 1 ) ) ∧ ( ( ( f 0 ) = 0 ) ∧ ( ( f 1 ) = 1 ) ) ) } ) , ( _root_.IsGreatest { r : ℝ | ( ∀ f ∈ C , ( r ≤ ( Calculus.integralOver ( Set.Ioo ( 0 : ℝ ) 1 ) ( fun x => ( abs ( ( _root_.deriv f x ) - ( f x ) ) ) ) ) ) ) } PutnamBench.putnam_1980_a6_solution )
```

### `putnam_1981_a1` · `PutnamBench.putnam_1981_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( ∀ ( n k : ℕ ) , Prop ) ) , ∀ ( _ : ∀ ( n k : ℕ ) , ( ( P n k ) ↔ ( ( 5 ^ k ) ∣ ( ∏ m ∈ Finset.Icc 1 n , ( m ^ m ) ) ) ) ) , ∀ ( E : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ n ∈ { j : ℕ | ( j ≥ 1 ) } , ( ( P n ( E n ) ) ∧ ( ∀ k : ℕ , ( ∀ ( _ : ( P n k ) ) , ( k ≤ ( E n ) ) ) ) ) ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ( E n ) / ( n ^ 2 ) ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_1981_a1_solution ) )
```

### `putnam_1981_a3` · `PutnamBench.putnam_1981_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : @Eq ( ℝ → ℝ ) f ( fun t => ( ( Real.exp ( - t ) ) * ( Calculus.integralOver ( Set.Ico ( 0 : ℝ ) t ) ( fun y => ( Calculus.integralOver ( Set.Ico ( 0 : ℝ ) t ) ( fun x => ( ( ( Real.exp x ) - ( Real.exp y ) ) / ( x - y ) ) ) ) ) ) ) ) ) , ( ( ∃ L : ℝ , ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( f x ) : ℝ ) ) Filter.atTop ( nhds L ) ) ) ) ↔ PutnamBench.putnam_1981_a3_solution
```

### `putnam_1981_a5` · `PutnamBench.putnam_1981_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( Q : ( ( Polynomial ℝ ) → ( Polynomial ℝ ) ) ) , ∀ ( _ : @Eq ( ( Polynomial ℝ ) → ( Polynomial ℝ ) ) Q ( fun P => ( ( ( ( ( Polynomial.X ^ 2 ) + 1 ) * P ) * ( Polynomial.derivative P ) ) + ( Polynomial.X * ( ( P ^ 2 ) + ( ( Polynomial.derivative P ) ^ 2 ) ) ) ) ) ) , ∀ ( n : ( ( Polynomial ℝ ) → ℝ ) ) , ∀ ( _ : @Eq ( ( Polynomial ℝ ) → ℝ ) n ( fun P => ( Set.ncard { x ∈ ( Set.Ioi ( 1 : ℝ ) ) | ( ( P x ) = 0 ) } ) ) ) , ( ∀ ( P : ( Polynomial ℝ ) ) , ( ( Set.ncard { x : ℝ | ( ( Polynomial.eval x ( Q P ) ) = 0 ) } ) ≥ ( ( 2 * ( n P ) ) - 1 ) ) ) ↔ PutnamBench.putnam_1981_a5_solution
```

### `putnam_1982_a2` · `PutnamBench.putnam_1982_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( B : ( ℕ → ( ℝ → ℝ ) ) ) , ∀ ( _ : @Eq ( ℕ → ( ℝ → ℝ ) ) B ( fun n x => ( ∑ k ∈ Finset.Icc 1 n , ( k ^ x ) ) ) ) , ∀ ( f : ( ℕ → ℝ ) ) , ∀ ( _ : @Eq ( ℕ → ℝ ) f ( fun n => ( ( B n ( Real.logb n 2 ) ) / ( ( n * ( Real.logb 2 n ) ) ^ 2 ) ) ) ) , ( ( ∃ L : ℝ , ( Filter.Tendsto ( fun ( N : ℕ ) => ( ( ∑ j ∈ Finset.Icc 2 N , ( f j ) ) : ℝ ) ) Filter.atTop ( nhds L ) ) ) ) ↔ PutnamBench.putnam_1982_a2_solution
```

### `putnam_1982_a3` · `PutnamBench.putnam_1982_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( Filter.Tendsto ( fun ( t : ℝ ) => ( ( intervalIntegral ( fun ( x : ℝ ) => ( ( ( Real.arctan ( Real.pi * x ) ) - ( Real.arctan x ) ) / x ) ) 0 t MeasureTheory.volume ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_1982_a3_solution ) )
```

### `putnam_1982_a4` · `PutnamBench.putnam_1982_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( solution : ( ∀ ( y z : ( ℝ → ℝ ) ) , Prop ) ) , ∀ ( _ : ∀ ( y z : ( ℝ → ℝ ) ) , ( ( solution y z ) ↔ ( ( ( y 0 ) = 1 ) ∧ ( ( ( z 0 ) = 0 ) ∧ ( ( ContDiff ℝ 1 y ) ∧ ( ( ContDiff ℝ 1 z ) ∧ ( ∀ x : ℝ , ( ( ( ( deriv ( y : ℝ → _ ) ) x ) = ( ( - 1 ) * ( ( z x ) ^ 3 ) ) ) ∧ ( ( ( deriv ( z : ℝ → _ ) ) x ) = ( ( y x ) ^ 3 ) ) ) ) ) ) ) ) ) ) , ∀ ( f g : ( ℝ → ℝ ) ) , ∀ ( _ : ( solution f g ) ) , ∀ ( _ : ( ¬ ( ∃ ( f₁ g₁ : ( ℝ → ℝ ) ) , ( ( ( f ≠ f₁ ) ∨ ( g ≠ g₁ ) ) ∧ ( solution f₁ g₁ ) ) ) ) ) , ( ∃ L : ℝ , ( ( L > 0 ) ∧ ( ( Function.Periodic f L ) ∧ ( Function.Periodic g L ) ) ) )
```

### `putnam_1982_a5` · `PutnamBench.putnam_1982_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c d : ℤ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ∧ ( d > 0 ) ) ) , ∀ ( _ : ( ( a + c ) ≤ 1982 ) ) , ∀ ( _ : ( ( ( ( a / b ) + ( c / d ) ) : ℝ ) < ( 1 : ℝ ) ) ) , ( ( ( ( 1 - ( a / b ) ) - ( c / d ) ) : ℝ ) > ( ( 1 / ( 1983 ^ 3 ) ) : ℝ ) )
```

### `putnam_1982_a6` · `PutnamBench.putnam_1982_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∀ ( b : ( ℕ → ℕ ) ) , ∀ ( x : ( ℕ → ℝ ) ) , ∀ ( _ : ( Set.BijOn b { m : ℕ | ( m ≥ 1 ) } { m : ℕ | ( m ≥ 1 ) } ) ) , ∀ ( _ : ( _root_.StrictAntiOn ( fun n => ( abs ( x n ) ) ) { m : ℕ | ( m ≥ 1 ) } ) ) , ∀ ( _ : ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ( ( abs ( ( b n ) - n ) ) : ℝ ) * ( abs ( x n ) ) ) : ℝ ) ) Filter.atTop ( nhds 0 ) ) ) , ∀ ( _ : ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ∑ k ∈ Finset.Icc 1 n , ( x k ) ) : ℝ ) ) Filter.atTop ( nhds 1 ) ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ∑ k ∈ Finset.Icc 1 n , ( x ( b k ) ) ) : ℝ ) ) Filter.atTop ( nhds 1 ) ) ) ↔ PutnamBench.putnam_1982_a6_solution
```

### `putnam_1983_a1` · `PutnamBench.putnam_1983_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( Set.encard { n : ℤ | ( ( n > 0 ) ∧ ( ( n ∣ ( 10 ^ 40 ) ) ∨ ( n ∣ ( 20 ^ 30 ) ) ) ) } ) = PutnamBench.putnam_1983_a1_solution )
```

### `putnam_1983_a3` · `PutnamBench.putnam_1983_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ℕ ) , ∀ ( F : ( ℕ → ℕ ) ) , ∀ ( _ : ( ( _root_.Odd p ) ∧ ( Nat.Prime p ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( F n ) = ( ∑ i ∈ Finset.range ( IRStatement.natSub p 1 ) , ( ( i + 1 ) * ( n ^ i ) ) ) ) ) ) , ∀ a ∈ ( Finset.Icc 1 p ) , ∀ b ∈ ( Finset.Icc 1 p ) , ∀ ( _ : ( a ≠ b ) ) , ( ¬ ( ( Nat.ModEq p ( F a ) ( F b ) ) ) )
```

### `putnam_1983_a4` · `PutnamBench.putnam_1983_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k m : ℕ ) , ∀ ( S : ℤ ) , ∀ ( _ : ( k > 0 ) ) , ∀ ( _ : ( m = ( IRStatement.natSub ( 6 * k ) 1 ) ) ) , ∀ ( _ : ( S = ( ∑ j ∈ Finset.Icc 1 ( IRStatement.natSub ( 2 * k ) 1 ) , ( ( ( - 1 ) ^ ( j + 1 ) ) * ( ( Nat.choose m ( IRStatement.natSub ( 3 * j ) 1 ) ) : ℤ ) ) ) ) ) , ( S ≠ 0 )
```

### `putnam_1983_a5` · `PutnamBench.putnam_1983_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∃ α : ℝ , ( ( α > 0 ) ) ∧ ( ∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ( _root_.Even ( ( Int.floor ( α ^ n ) ) - n ) ) ) ) ) ↔ PutnamBench.putnam_1983_a5_solution
```

### `putnam_1983_a6` · `PutnamBench.putnam_1983_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( F : ( ℝ → ℝ ) ) , ∀ ( _ : @Eq ( ℝ → ℝ ) F ( fun a => ( ( ( a ^ 4 ) / ( Real.exp ( a ^ 3 ) ) ) * ( intervalIntegral ( fun ( x : ℝ ) => ( intervalIntegral ( fun ( y : ℝ ) => ( Real.exp ( ( x ^ 3 ) + ( y ^ 3 ) ) ) ) 0 ( a - x ) MeasureTheory.volume ) ) 0 a MeasureTheory.volume ) ) ) ) , ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( F x ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_1983_a6_solution ) )
```

### `putnam_1984_a2` · `PutnamBench.putnam_1984_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∑' ( k : ↥ ( Set.Ici ( 1 : ℕ ) ) ) , ( ( ( 6 ^ ( k : ℕ ) ) / ( ( ( 3 ^ ( ( k : ℕ ) + 1 ) ) - ( 2 ^ ( ( k : ℕ ) + 1 ) ) ) * ( ( 3 ^ ( k : ℕ ) ) - ( 2 ^ ( k : ℕ ) ) ) ) ) : ℝ ) ) = PutnamBench.putnam_1984_a2_solution )
```

### `putnam_1984_a3` · `PutnamBench.putnam_1984_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( a b : ℝ ) , ∀ ( «Mₙ» : ( ℝ → ( Matrix ( Fin ( 2 * n ) ) ( Fin ( 2 * n ) ) ℝ ) ) ) , ∀ ( polyabn : ( ( Fin 3 ) → ℝ ) ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( _ : ( a ≠ b ) ) , ∀ ( _ : ( «Mₙ» = ( fun ( x : ℝ ) ( i j : ( Fin ( 2 * n ) ) ) => ( if ir_h : ( i = j ) then x else ( if ir_h : ( _root_.Even ( ( i + j ) : ℕ ) ) then a else b ) ) ) ) ) , ∀ ( _ : ( ( ( polyabn 0 ) = a ) ∧ ( ( ( polyabn 1 ) = b ) ∧ ( ( polyabn 2 ) = n ) ) ) ) , ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( ( Matrix.det ( «Mₙ» x ) ) / ( ( x - a ) ^ ( IRStatement.natSub ( 2 * n ) 2 ) ) ) : ℝ ) ) ( nhdsWithin a { x : ℝ | x ≠ a } ) ( nhds ( PutnamBench.putnam_1984_a3_solution polyabn ) ) )
```

### `putnam_1984_a5` · `PutnamBench.putnam_1984_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( R : ( Set ( ( Fin 3 ) → ℝ ) ) ) , ∀ ( w : ( ( ( Fin 3 ) → ℝ ) → ℝ ) ) , ∀ ( _ : ( R = { p : ( ( Fin 3 ) → ℝ ) | ( ( ∀ i : ( Fin 3 ) , ( ( p i ) ≥ 0 ) ) ∧ ( ( ( ( p 0 ) + ( p 1 ) ) + ( p 2 ) ) ≤ 1 ) ) } ) ) , ∀ ( _ : ( ∀ p : ( ( Fin 3 ) → ℝ ) , ( ( w p ) = ( ( ( 1 - ( p 0 ) ) - ( p 1 ) ) - ( p 2 ) ) ) ) ) , ( match PutnamBench.putnam_1984_a5_solution with | ( a , b , c , d , n ) => ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ∧ ( d > 0 ) ∧ ( n > 0 ) ∧ ( ( Calculus.integralOver R ( fun p => ( ( ( ( ( p 0 ) ^ 1 ) * ( ( p 1 ) ^ 9 ) ) * ( ( p 2 ) ^ 8 ) ) * ( ( w p ) ^ 4 ) ) ) ) = ( ( ( ( ( Nat.factorial a ) * ( Nat.factorial b ) ) * ( Nat.factorial c ) ) * ( Nat.factorial d ) ) / ( Nat.factorial n ) ) ) ) )
```

### `putnam_1984_a6` · `PutnamBench.putnam_1984_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( Option.some ( f n ) ) = ( List.find? ( fun d => ( if ir_h : ( d ≠ 0 ) then Bool.true else Bool.false ) ) ( Nat.digits 10 ( Nat.factorial n ) ) ) ) ) ) , ∀ ( IsPeriodicFrom : ( ∀ ( x : ℕ ) ( «φ» : ( ℕ → ℕ ) ) ( p : ℕ ) , Prop ) ) , ∀ ( _ : ∀ ( x : ℕ ) ( «φ» : ( ℕ → ℕ ) ) ( p : ℕ ) , ( ( IsPeriodicFrom x «φ» p ) ↔ ( Function.Periodic ( «φ» ∘ ( fun t => ( t + x ) ) ) p ) ) ) , ∀ ( P : ( ∀ ( x : ℕ ) ( g : ( ℕ → ℕ ) ) ( p : ℕ ) , Prop ) ) , ∀ ( _ : ∀ ( x : ℕ ) ( g : ( ℕ → ℕ ) ) ( p : ℕ ) , ( ( P x g p ) ↔ ( _root_.ite ( _root_.Eq p 0 ) ( ( q : ℕ ) → ( ( ∀ ( _ : ( q > 0 ) ) , ( ¬ ( IsPeriodicFrom x g q ) ) ) ) ) ( _root_.IsLeast { q : ℕ | ( ( 0 < q ) ∧ ( IsPeriodicFrom x g q ) ) } p ) ) ) ) , ( ∃ g : ( ℕ → ℕ ) , ( ∀ ( k : ℕ ) , ∀ ( _ : ( k > 0 ) ) , ∀ ( a : ( ( Fin k ) → ℕ ) ) , ∀ ( _ : ( Function.Injective a ) ) , ( ( f ( ∑ ( i : Fin k ) , ( 5 ^ ( a i ) ) ) ) = ( g ( ∑ ( i : Fin k ) , ( a i ) ) ) ) ) ∧ ( ( P 1 g PutnamBench.putnam_1984_a6_solution ) ) )
```

### `putnam_1985_a1` · `PutnamBench.putnam_1985_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( match PutnamBench.putnam_1985_a1_solution with | ( a , b , c , d ) => ( ( Set.ncard { ( A₁ , A₂ , A₃ ) : ( ( Set ℤ ) × ( ( Set ℤ ) × ( Set ℤ ) )) | ( ( ( ( A₁ ∪ A₂ ) ∪ A₃ ) = ( Calculus.numbersFrom 1 10 ) ) ∧ ( ( ( A₁ ∩ A₂ ) ∩ A₃ ) = ∅ ) ) } ) = ( ( ( ( 2 ^ a ) * ( 3 ^ b ) ) * ( 5 ^ c ) ) * ( 7 ^ d ) ) ) )
```

### `putnam_1985_a3` · `PutnamBench.putnam_1985_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( d : ℝ ) , ∀ ( a : ( ℕ → ( ℕ → ℝ ) ) ) , ∀ ( _ : ( ∀ m : ℕ , ( ( a m 0 ) = ( d / ( 2 ^ m ) ) ) ) ) , ∀ ( _ : ( ∀ ( m j : ℕ ) , ( ( a m ( j + 1 ) ) = ( ( ( a m j ) ^ 2 ) + ( 2 * ( a m j ) ) ) ) ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( a n n ) : ℝ ) ) Filter.atTop ( nhds ( PutnamBench.putnam_1985_a3_solution d ) ) )
```

### `putnam_1985_a4` · `PutnamBench.putnam_1985_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℕ ) ) , ∀ ( _ : ( ( a 1 ) = 3 ) ) , ∀ ( _ : ( ∀ ( i : ℕ ) , 1 ≤ i → ( ( a ( i + 1 ) ) = ( 3 ^ ( a i ) ) ) ) ) , ( { k : ( Fin ( 99 + 1 ) ) | ( ∀ N : ℕ , ( ∃ ( i : ℕ ) , i ≥ N ∧ ( ( ( a i ) % 100 ) = k ) ) ) } = PutnamBench.putnam_1985_a4_solution )
```

### `putnam_1985_a5` · `PutnamBench.putnam_1985_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( I : ( ℕ → ℝ ) ) , ∀ ( _ : @Eq ( ℕ → ℝ ) I ( fun m => ( intervalIntegral ( fun ( x : ℝ ) => ( ∏ k ∈ Finset.Icc 1 m , ( Real.cos ( k * x ) ) ) ) 0 ( 2 * Real.pi ) MeasureTheory.volume ) ) ) , ( ( Finset.filter ( fun m => ( ( I m ) ≠ 0 ) ) ( Finset.Icc 1 10 ) ) = PutnamBench.putnam_1985_a5_solution )
```

### `putnam_1985_a6` · `PutnamBench.putnam_1985_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( «Γ» : ( ( Polynomial ℝ ) → ℝ ) ) , ∀ ( f : ( Polynomial ℝ ) ) , ∀ ( _ : ( «Γ» = ( fun ( p : ( Polynomial ℝ ) ) => ( ∑ k ∈ Finset.range ( ( Polynomial.natDegree p ) + 1 ) , ( ( Polynomial.coeff p k ) ^ 2 ) ) ) ) ) , ∀ ( _ : ( f = ( ( ( 3 * ( Polynomial.X ^ 2 ) ) + ( 7 * Polynomial.X ) ) + 2 ) ) ) , let g := PutnamBench.putnam_1985_a6_solution ; ( ( ( g 0 ) = 1 ) ) ∧ ( ∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 1 ) ) , ( ( «Γ» ( f ^ n ) ) = ( «Γ» ( g ^ n ) ) ) )
```

### `putnam_1986_a1` · `PutnamBench.putnam_1986_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Set ℝ ) ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( S = { x : ℝ | ( ( ( x ^ 4 ) + 36 ) ≤ ( 13 * ( x ^ 2 ) ) ) } ) ) , ∀ ( _ : ( f = ( fun ( x : ℝ ) => ( ( x ^ 3 ) - ( 3 * x ) ) ) ) ) , ( IsGreatest { r : ℝ | ( ∃ x ∈ S , ( ( f x ) = r ) ) } PutnamBench.putnam_1986_a1_solution )
```

### `putnam_1986_a2` · `PutnamBench.putnam_1986_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( Nat.floor ( ( ( 10 : ℝ ) ^ 20000 ) / ( ( 10 ^ 100 ) + 3 ) ) ) % 10 ) = PutnamBench.putnam_1986_a2_solution )
```

### `putnam_1986_a3` · `PutnamBench.putnam_1986_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( cot : ( ℝ → ℝ ) ) , ∀ ( _ : @Eq ( ℝ → ℝ ) cot ( fun «θ» => ( ( Real.cos «θ» ) / ( Real.sin «θ» ) ) ) ) , ∀ ( arccot : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ t : ℝ , ∀ ( _ : ( t ≥ 0 ) ) , ( ( ( arccot t ) ∈ ( Set.Ioc ( 0 : ℝ ) ( Real.pi / 2 ) ) ) ∧ ( ( cot ( arccot t ) ) = t ) ) ) ) , ( ( ∑' ( n : ℕ ) , ( ( arccot ( ( ( n ^ 2 ) + n ) + 1 ) ) : ℝ ) ) = PutnamBench.putnam_1986_a3_solution )
```

### `putnam_1986_a4` · `PutnamBench.putnam_1986_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℕ → ℕ ) ) , ∀ ( _ : @Eq ( ℕ → ℕ ) f ( fun n => ( Set.ncard { A : ( Matrix ( Fin n ) ( Fin n ) ℤ ) | ( ( ∀ ( i j : ( Fin n ) ) , ( ( A i j ) ∈ { ( - 1 ) , 0 , 1 } ) ) ∧ ( ∃ S : ℤ , ( ∀ «ϕ» : ( Equiv.Perm ( Fin n ) ) , ( ( ∑ ( i : Fin n ) , ( A i ( «ϕ» i ) ) ) = S ) ) ) ) } ) ) ) , ( match PutnamBench.putnam_1986_a4_solution with | ( a1 , b1 , a2 , b2 , a3 , b3 , a4 ) => ( ∀ n : ℕ , ∀ ( _ : ( n > 0 ) ) , ( ( f n ) = ( ( ( ( a1 * ( b1 ^ n ) ) + ( a2 * ( b2 ^ n ) ) ) + ( a3 * ( b3 ^ n ) ) ) + a4 ) ) ) )
```

### `putnam_1986_a5` · `PutnamBench.putnam_1986_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : 1 ≤ n ) , ∀ ( f : ( ( Fin n ) → ( ( ( Fin n ) → ℝ ) → ℝ ) ) ) , ∀ ( _ : ( ∀ i : ( Fin n ) , ( ContDiff ℝ 2 ( f i ) ) ) ) , ∀ ( C : ( ( Fin n ) → ( Fin n ) → ℝ ) ) , ∀ ( _ : ( ∀ ( i j : ( Fin n ) ) , ( ∀ x : ( ( Fin n ) → ℝ ) , ( ( ( ( Calculus.partialDeriv ( f i ) j ) x ) - ( ( Calculus.partialDeriv ( f j ) i ) x ) ) = ( C i j ) ) ) ) ) , depends_only% [ n , f , C ] ( ∃ g : ( ( ( Fin n ) → ℝ ) → ℝ ) , ∀ ( i : ( Fin n ) ) , ( _root_.IsLinearMap ℝ ( fun x => ( ( f i x ) + ( ( Calculus.partialDeriv g i ) x ) ) ) ) )
```

### `putnam_1986_a6` · `PutnamBench.putnam_1986_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( a : ( ℕ → ℝ ) ) , ∀ ( b : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ i ∈ ( Finset.Icc 1 n ) , ( ( b i ) > 0 ) ) ) , ∀ ( _ : ( ∀ i ∈ ( Finset.Icc 1 n ) , ∀ j ∈ ( Finset.Icc 1 n ) , ( ∀ ( _ : ( ( b i ) = ( b j ) ) ) , ( i = j ) ) ) ) , ∀ ( f : ( Polynomial ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( ( ( 1 - x ) ^ n ) * ( f x ) ) = ( 1 + ( ∑ ( i : ↥ ( Finset.Icc 1 n ) ) , ( ( a i ) * ( x ^ ( b i ) ) ) ) ) ) ) ) , ( ( f 1 ) = ( PutnamBench.putnam_1986_a6_solution b n ) )
```

### `putnam_1987_a1` · `PutnamBench.putnam_1987_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A B C D : ( Set ( ℝ × ℝ ) ) ) , ∀ ( _ : ( A = { ( x , y ) : ( ℝ × ℝ ) | ( ( ( ( x ^ 2 ) + ( y ^ 2 ) ) ≠ 0 ) ∧ ( ( ( x ^ 2 ) - ( y ^ 2 ) ) = ( x / ( ( x ^ 2 ) + ( y ^ 2 ) ) ) ) ) } ) ) , ∀ ( _ : ( B = { ( x , y ) : ( ℝ × ℝ ) | ( ( ( ( x ^ 2 ) + ( y ^ 2 ) ) ≠ 0 ) ∧ ( ( ( ( 2 * x ) * y ) + ( y / ( ( x ^ 2 ) + ( y ^ 2 ) ) ) ) = 3 ) ) } ) ) , ∀ ( _ : ( C = { ( x , y ) : ( ℝ × ℝ ) | ( ( ( ( x ^ 3 ) - ( ( 3 * x ) * ( y ^ 2 ) ) ) + ( 3 * y ) ) = 1 ) } ) ) , ∀ ( _ : ( D = { ( x , y ) : ( ℝ × ℝ ) | ( ( ( ( ( 3 * ( x ^ 2 ) ) * y ) - ( 3 * x ) ) - ( y ^ 3 ) ) = 0 ) } ) ) , ( ( A ∩ B ) = ( C ∩ D ) )
```

### `putnam_1987_a2` · `PutnamBench.putnam_1987_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( seqind seqsize f : ( ℕ → ℕ ) ) , ∀ ( _ : ( ( ( seqind 1 ) = 1 ) ∧ ( ∀ ( i : ℕ ) , 2 ≤ i → ( ( seqind i ) = ( ( seqind ( IRStatement.natSub i 1 ) ) + ( List.length ( Nat.digits 10 ( IRStatement.natSub i 1 ) ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ ( i : ℕ ) , 1 ≤ i → ( ∀ j : ( Fin ( List.length ( Nat.digits 10 i ) ) ) , ( ( seqsize ( ( seqind i ) + j ) ) = ( List.length ( Nat.digits 10 i ) ) ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( f n ) = ( seqsize ( 10 ^ n ) ) ) ) ) , ( ( f 1987 ) = PutnamBench.putnam_1987_a2_solution )
```

### `putnam_1987_a5` · `PutnamBench.putnam_1987_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( curl : ( ( ( ( Fin 3 ) → ℝ ) → ( Fin 3 ) → ℝ ) → ( ( Fin 3 ) → ℝ ) → ( ( Fin 3 ) → ℝ ) ) ) , ∀ ( _ : ( ∀ f : ( ( ( Fin 3 ) → ℝ ) → ( ( Fin 3 ) → ℝ ) ) , ( ∀ x : ( ( Fin 3 ) → ℝ ) , ( ( curl f x ) = ( ![ ( ( ( Calculus.partialDeriv f 1 ) x 2 ) - ( ( Calculus.partialDeriv f 2 ) x 1 ) ) , ( ( ( Calculus.partialDeriv f 2 ) x 0 ) - ( ( Calculus.partialDeriv f 0 ) x 2 ) ) , ( ( ( Calculus.partialDeriv f 0 ) x 1 ) - ( ( Calculus.partialDeriv f 1 ) x 0 ) ) ] ) ) ) ) ) , ∀ ( G : ( ( ( Fin 2 ) → ℝ ) → ( ( Fin 3 ) → ℝ ) ) ) , ∀ ( _ : ( ∀ ( x y : ℝ ) , ( ( G ( ![ x , y ] ) ) = ( ![ ( ( - y ) / ( ( x ^ 2 ) + ( 4 * ( y ^ 2 ) ) ) ) , ( x / ( ( x ^ 2 ) + ( 4 * ( y ^ 2 ) ) ) ) , 0 ] ) ) ) ) , ( ( ∃ F : ( ( ( Fin 3 ) → ℝ ) → ( ( Fin 3 ) → ℝ ) ) , ( ( ContDiffOn ℝ 1 F { v : ( ( Fin 3 ) → ℝ ) | ( v ≠ ( ![ 0 , 0 , 0 ] ) ) } ) ) ∧ ( ( ∀ ( x : ( ( Fin 3 ) → ℝ ) ) , ∀ ( _ : ( x ≠ 0 ) ) , ( ( curl F x ) = 0 ) ) ∧ ( ( ∀ ( x y : ℝ ) , ( ( F ( ![ x , y , 0 ] ) ) = ( G ( ![ x , y ] ) ) ) ) ) ) ) ) ↔ PutnamBench.putnam_1987_a5_solution
```

### `putnam_1987_a6` · `PutnamBench.putnam_1987_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℕ ) ) , ∀ ( _ : @Eq ( ℕ → ℕ ) a ( fun n => ( Set.ncard { i : ( Fin ( List.length ( Nat.digits 3 n ) ) ) | ( ( Calculus.entry ( Nat.digits 3 n ) i ) = 0 ) } ) ) ) , ( { x : ℝ | ( ( x > 0 ) ∧ ( Summable ( fun ( n : ℕ ) => ( ( ( x ^ ( a n ) ) / ( n ^ 3 ) ) : ℝ ) ) ) ) } = PutnamBench.putnam_1987_a6_solution )
```

### `putnam_1988_a1` · `PutnamBench.putnam_1988_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( R : _ ) , ∀ ( _ : R = { p : ( ( Fin 2 ) → ℝ ) | ( ( ( ( abs ( p 0 ) ) - ( abs ( p 1 ) ) ) ≤ 1 ) ∧ ( ( abs ( p 1 ) ) ≤ 1 ) ) } ) , ( ( Calculus.area R ) = PutnamBench.putnam_1988_a1_solution )
```

### `putnam_1988_a2` · `PutnamBench.putnam_1988_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : @Eq ( ℝ → ℝ ) f ( fun x => ( Real.exp ( x ^ 2 ) ) ) ) , PutnamBench.putnam_1988_a2_solution ↔ ( ( ∃ a b : ℝ , ( ( a < b ) ) ∧ ( ( ∃ g : ( ℝ → ℝ ) , ( ( ∃ ( x : ℝ ) , ( ( a < x ) ∧ ( x < b ) ) ∧ ( ( g x ) ≠ 0 ) ) ) ∧ ( ( ( DifferentiableOn ℝ g ( Set.Ioo a b ) ) ) ∧ ( ∀ ( x : ℝ ) , ∀ ( _ : ( ( a < x ) ∧ ( x < b ) ) ) , ( ( ( deriv ( ( fun y => ( ( f y ) * ( g y ) ) ) : ℝ → _ ) ) x ) = ( ( ( deriv ( f : ℝ → _ ) ) x ) * ( ( deriv ( g : ℝ → _ ) ) x ) ) ) ) ) ) ) ) )
```

### `putnam_1988_a3` · `PutnamBench.putnam_1988_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { x : ℝ | ( ∃ L : ℝ , ( Filter.Tendsto ( fun ( t : ℕ ) => ( ∑ n ∈ Finset.Icc 1 t , ( ( ( ( 1 / n ) / ( Real.sin ( 1 / n ) ) ) - 1 ) ^ x ) ) ) Filter.atTop ( nhds L ) ) ) } = PutnamBench.putnam_1988_a3_solution )
```

### `putnam_1988_a4` · `PutnamBench.putnam_1988_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ( ∀ ( n : ℕ ) , Prop ) ) , ∀ ( _ : ∀ ( n : ℕ ) , ( ( p n ) ↔ ( ∀ color : ( ( EuclideanSpace ℝ ( Fin 2 ) ) → ( Fin n ) ) , ( ∃ r q : ( EuclideanSpace ℝ ( Fin 2 ) ) , ( ( ( color r ) = ( color q ) ) ∧ ( ( Dist.dist r q ) = 1 ) ) ) ) ) ) , ( match PutnamBench.putnam_1988_a4_solution with | ( a , b ) => ( ( ( p 3 ) ↔ a ) ∧ ( ( p 9 ) ↔ b ) ) )
```

### `putnam_1988_a5` · `PutnamBench.putnam_1988_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∃ f : ( ℝ → ℝ ) , ( ∀ ( x : ℝ ) , ∀ ( _ : ( x > 0 ) ) , ( ( ( f ( f x ) ) = ( ( 6 * x ) - ( f x ) ) ) ∧ ( ( f x ) > 0 ) ) ) ∧ ( ∀ ( g : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ∀ ( _ : ( x > 0 ) ) , ( ( ( g ( g x ) ) = ( ( 6 * x ) - ( g x ) ) ) ∧ ( ( g x ) > 0 ) ) ) ) , ∀ ( x : ℝ ) , ∀ ( _ : ( x > 0 ) ) , ( ( f x ) = ( g x ) ) ) )
```

### `putnam_1988_a6` · `PutnamBench.putnam_1988_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∀ ( F : Type u_1 ) ( V : Type u_2 ) , ∀ [ _root_.Field F ] , ∀ [ _root_.AddCommGroup V ] , ∀ [ _root_.Module F V ] , ∀ ( _ : ( _root_.FiniteDimensional F V ) ) , ∀ ( n : ℕ ) , ∀ ( A : ( Module.End F V ) ) , ∀ ( evecs : ( Set V ) ) , ∀ ( _ : ( ( n = ( Module.finrank F V ) ) ∧ ( ( evecs ⊆ { v : V | ( ∃ g : F , ( Module.End.HasEigenvector A g v ) ) } ) ∧ ( ( ( Set.encard evecs ) = ( n + 1 ) ) ∧ ( ∀ sevecs : ( ( Fin n ) → V ) , ( ∀ ( _ : ( ( Set.range sevecs ⊆ evecs ) ∧ ( ( Set.encard ( Set.range sevecs ) ) = n ) ) ) , ( _root_.LinearIndependent F sevecs ) ) ) ) ) ) ) , ( ∃ c : F , ( A = ( c • LinearMap.id ) ) ) ) ↔ PutnamBench.putnam_1988_a6_solution
```

### `putnam_1989_a1` · `PutnamBench.putnam_1989_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( alternating : ( ( List ℕ ) → Prop ) ) , ∀ ( _ : ∀ ( l : ( List ℕ ) ) , ( alternating l ↔ ( ( _root_.Odd ( List.length l ) ) ∧ ( ∀ i : ( Fin ( List.length l ) ) , ( ( Calculus.entry l i ) = ( if ir_h : ( _root_.Even ( i : ℕ ) ) then 1 else 0 ) ) ) ) ) ) , ( ( Set.encard { p : ℕ | ( ( Nat.Prime p ) ∧ ( alternating ( Nat.digits 10 p ) ) ) } ) = PutnamBench.putnam_1989_a1_solution )
```

### `putnam_1989_a2` · `PutnamBench.putnam_1989_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ) ) , ( ( Calculus.integralOver ( Set.Ioo ( 0 : ℝ ) a ) ( fun x => ( Calculus.integralOver ( Set.Ioo ( 0 : ℝ ) b ) ( fun y => ( Real.exp ( Max.max ( ( b ^ 2 ) * ( x ^ 2 ) ) ( ( a ^ 2 ) * ( y ^ 2 ) ) ) ) ) ) ) ) = ( PutnamBench.putnam_1989_a2_solution a b ) )
```

### `putnam_1989_a3` · `PutnamBench.putnam_1989_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( z : ℂ ) , ∀ ( _ : ( ( ( ( ( 11 * ( z ^ 10 ) ) + ( ( 10 * Complex.I ) * ( z ^ 9 ) ) ) + ( ( 10 * Complex.I ) * z ) ) - 11 ) = 0 ) ) , ( ( Norm.norm z ) = 1 )
```

Grammar regression for Decade1980A: 4595/4595 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## Decade1980B

SHA-256 of the checked page: `7b2d3bcfd7b1e65ce251f115bc4524db0e8c29a359e148ba5dcfc085f2e76758`
SHA-256 of the Lean files that declare its statements: `d23b3ffb0359c71844962e4c16d087e3d49f7651c5d14c4c3c3165d5bd564cc8`

### `putnam_1980_b1` · `PutnamBench.putnam_1980_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( c : ℝ ) , ( ∀ ( x : ℝ ) , ( ( ( ( Real.exp x ) + ( Real.exp ( - x ) ) ) / 2 ) ≤ ( Real.exp ( c * ( x ^ 2 ) ) ) ) ) ↔ ( c ∈ PutnamBench.putnam_1980_b1_solution )
```

### `putnam_1980_b3` · `PutnamBench.putnam_1980_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℝ ) , ∀ ( u : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( ( u 0 ) = a ) ∧ ( ∀ n : ℕ , ( ( u ( n + 1 ) ) = ( ( 2 * ( u n ) ) - ( n ^ 2 ) ) ) ) ) ) , ( ∀ ( n : ℕ ) , ( ( u n ) > 0 ) ) ↔ ( a ∈ PutnamBench.putnam_1980_b3_solution )
```

### `putnam_1980_b4` · `PutnamBench.putnam_1980_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( T : Type _ ) , ∀ ( X : ( Finset T ) ) , ∀ ( A : ( ( Fin ( 1065 + 1 ) ) → ( Finset T ) ) ) , ∀ ( _ : ( ( Finset.card X ) ≥ 10 ) ) , ∀ ( _ : ( ∀ i : ( Fin ( 1065 + 1 ) ) , ( ( ( A i ) ⊆ X ) ∧ ( ( ( Finset.card ( A i ) ) : ℚ ) > ( ( ( 1 / 2 ) * ( Finset.card X ) ) : ℚ ) ) ) ) ) , ( ∃ Y : ( Finset T ) , ( ( Y ⊆ X ) ) ∧ ( ( ( ( Finset.card Y ) = 10 ) ) ∧ ( ∀ ( i : ( Fin ( 1065 + 1 ) ) ) , ( ∃ y ∈ Y , ( y ∈ ( A i ) ) ) ) ) )
```

### `putnam_1980_b5` · `PutnamBench.putnam_1980_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( T : ( Set ℝ ) ) , ∀ ( _ : @Eq ( Set ℝ ) T ( ( Set.Icc ( 0 : ℝ ) 1 ) ) ) , ∀ ( P : ( ℝ → ( ℝ → ℝ ) → Prop ) ) , ∀ ( convex : ( ( ℝ → ℝ ) → Prop ) ) , ∀ ( S : ( ℝ → ( Set ( ℝ → ℝ ) ) ) ) , ∀ ( _ : ( ∀ t : ℝ , ( ∀ f : ( ℝ → ℝ ) , ( ( P t f ) ↔ ( ( ( ( f 1 ) - ( 2 * ( f ( 2 / 3 ) ) ) ) + ( f ( 1 / 3 ) ) ) ≥ ( t * ( ( ( f ( 2 / 3 ) ) - ( 2 * ( f ( 1 / 3 ) ) ) ) + ( f 0 ) ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ f : ( ℝ → ℝ ) , ( ( convex f ) ↔ ( ∀ u ∈ T , ∀ v ∈ T , ∀ s ∈ T , ( ( f ( ( s * u ) + ( ( 1 - s ) * v ) ) ) ≤ ( ( s * ( f u ) ) + ( ( 1 - s ) * ( f v ) ) ) ) ) ) ) ) , ∀ ( _ : ( S = ( fun ( t : ℝ ) => { f : ( ℝ → ℝ ) | ( ( ∀ x ∈ T , ( ( f x ) ≥ 0 ) ) ∧ ( ( _root_.StrictMonoOn f T ) ∧ ( ( convex f ) ∧ ( ( _root_.ContinuousOn f T ) ∧ ( P t f ) ) ) ) ) } ) ) ) , ∀ ( t : ℝ ) , ∀ ( _ : ( t ≥ 0 ) ) , ( PutnamBench.putnam_1980_b5_solution t ) ↔ ( ∀ f ∈ ( S t ) , ∀ g ∈ ( S t ) , ( ( f * g ) ∈ ( S t ) ) )
```

### `putnam_1980_b6` · `PutnamBench.putnam_1980_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( G : ( ( ℤ × ℤ ) → ℚ ) ) , ∀ ( _ : ( ∀ ( d n : ℕ ) , ( ∀ ( _ : ( d ≤ n ) ) , ( ( ∀ ( _ : ( d = 1 ) ) , ( ( G ( d , n ) ) = ( 1 / n ) ) ) ∧ ( ∀ ( _ : ( d > 1 ) ) , ( ( G ( d , n ) ) = ( ( d / n ) * ( ∑ i ∈ Finset.Icc d n , ( G ( ( d - 1 ) , ( i - 1 ) ) ) ) ) ) ) ) ) ) ) , ∀ ( d p : ℕ ) , ∀ ( _ : ( ( 1 < d ) ∧ ( d ≤ p ) ∧ ( _root_.Prime p ) ) ) , ( ¬ ( p ∣ ( Rat.den ( G ( d , p ) ) ) ) )
```

### `putnam_1981_b1` · `PutnamBench.putnam_1981_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℕ → ℝ ) ) , ∀ ( _ : @Eq ( ℕ → ℝ ) f ( fun n => ( ( 1 / ( n ^ 5 ) ) * ( ∑ h ∈ Finset.Icc 1 n , ( ∑ k ∈ Finset.Icc 1 n , ( ( ( 5 * ( ( h : ℝ ) ^ 4 ) ) - ( ( 18 * ( h ^ 2 ) ) * ( k ^ 2 ) ) ) + ( 5 * ( k ^ 4 ) ) ) ) ) ) ) ) , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( f m ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_1981_b1_solution ) )
```

### `putnam_1981_b2` · `PutnamBench.putnam_1981_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( ∀ ( _ : ( ℝ × ( ℝ × ℝ )) ) , Prop ) ) , ∀ ( _ : P = ( fun ( ( r , s , t ) : ( ℝ × ( ℝ × ℝ )) ) => ( ( 1 ≤ r ) ∧ ( r ≤ s ) ∧ ( ( s ≤ t ) ∧ ( t ≤ 4 ) ) ) ) ) , ∀ ( f : ( ( ℝ × ( ℝ × ℝ )) → ℝ ) ) , ∀ ( _ : @Eq ( ( ℝ × ( ℝ × ℝ )) → ℝ ) f ( fun p => ( match p with | ( r , s , t ) => ( ( ( ( ( r - 1 ) ^ 2 ) + ( ( ( s / r ) - 1 ) ^ 2 ) ) + ( ( ( t / s ) - 1 ) ^ 2 ) ) + ( ( ( 4 / t ) - 1 ) ^ 2 ) ) ) ) ) , ( IsLeast { y : ℝ | ( ∃ r s t : ℝ , ( ( P ( r , s , t ) ) ∧ ( ( f ( r , s , t ) ) = y ) ) ) } PutnamBench.putnam_1981_b2_solution )
```

### `putnam_1981_b3` · `PutnamBench.putnam_1981_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( ∀ ( n : ℕ ) , Prop ) ) , ∀ ( _ : ∀ ( n : ℕ ) , ( ( P n ) ↔ ( ∀ p : ℕ , ( ∀ ( _ : ( ( Nat.Prime p ) ∧ ( p ∣ ( ( n ^ 2 ) + 3 ) ) ) ) , ( ∃ k : ℕ , ( ( p ∣ ( ( k ^ 2 ) + 3 ) ) ∧ ( ( k ^ 2 ) < n ) ) ) ) ) ) ) , ∀ ( n : ℕ ) , ( ∃ m : ℕ , ( ( m > n ) ∧ ( P m ) ) )
```

### `putnam_1981_b4` · `PutnamBench.putnam_1981_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( VAB : ( ( Set ( Matrix ( Fin 5 ) ( Fin 7 ) ℝ ) ) → Prop ) ) , ∀ ( Vrank : ( ( Set ( Matrix ( Fin 5 ) ( Fin 7 ) ℝ ) ) → ℕ → Prop ) ) , ∀ ( _ : ( ∀ V : ( Set ( Matrix ( Fin 5 ) ( Fin 7 ) ℝ ) ) , ( ( ( VAB V ) ) = ( ( ∀ A ∈ V , ∀ B ∈ V , ( ∀ ( r s : ℝ ) , ( ( ( r • A ) + ( s • B ) ) ∈ V ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ V : ( Set ( Matrix ( Fin 5 ) ( Fin 7 ) ℝ ) ) , ( ∀ k : ℕ , ( ( ( Vrank V k ) ) = ( ( ∃ A ∈ V , ( ( Matrix.rank A ) = k ) ) ) ) ) ) ) , PutnamBench.putnam_1981_b4_solution ↔ ( ∀ ( V : ( Set ( Matrix ( Fin 5 ) ( Fin 7 ) ℝ ) ) ) , ∀ ( _ : ( VAB V ) ) , ∀ ( _ : ( Vrank V 0 ) ) , ∀ ( _ : ( Vrank V 1 ) ) , ∀ ( _ : ( Vrank V 2 ) ) , ∀ ( _ : ( Vrank V 4 ) ) , ∀ ( _ : ( Vrank V 5 ) ) , ( Vrank V 3 ) )
```

### `putnam_1981_b5` · `PutnamBench.putnam_1981_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( sumbits : ( ( List ℕ ) → ℤ ) ) , ∀ ( B : ( ℕ → ℤ ) ) , ∀ ( _ : ( ∀ bits : ( List ℕ ) , ( ( sumbits bits ) = ( ∑ ( i : Fin ( List.length bits ) ) , ( Calculus.entry bits i ) ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n > 0 ) ) , ( ( B n ) = ( sumbits ( Nat.digits 2 n ) ) ) ) ) , ( ( ∃ q : ℚ , ( ( Real.exp ( ∑' ( n : ↥ ( Set.Ici ( 1 : ℕ ) ) ) , ( ( ( B n ) / ( n * ( n + 1 ) ) ) : ℝ ) ) ) = q ) ) ) ↔ PutnamBench.putnam_1981_b5_solution
```

### `putnam_1982_b2` · `PutnamBench.putnam_1982_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A : ( ( ℝ × ℝ ) → ℕ ) ) , ∀ ( g I : ℝ ) , ∀ ( _ : ( A = ( fun ( ( x , y ) : ( ℝ × ℝ ) ) => ( Set.ncard { ( m , n ) : ( ℤ × ℤ ) | ( ( ( m ^ 2 ) + ( n ^ 2 ) ) ≤ ( ( x ^ 2 ) + ( y ^ 2 ) ) ) } ) ) ) ) , ∀ ( _ : ( g = ( ∑' ( k : ℕ ) , ( ( Real.exp ( - ( k ^ 2 ) ) ) : ℝ ) ) ) ) , ∀ ( _ : ( I = ( Calculus.integralAll ( fun ( y : ℝ ) => ( Calculus.integralAll ( fun ( x : ℝ ) => ( ( A ( x , y ) ) * ( Real.exp ( ( - ( x ^ 2 ) ) - ( y ^ 2 ) ) ) ) ) ) ) ) ) ) , ( I = ( PutnamBench.putnam_1982_b2_solution g ) )
```

### `putnam_1982_b3` · `PutnamBench.putnam_1982_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ( ℕ → ℝ ) ) , ∀ ( _ : @Eq ( ℕ → ℝ ) p ( fun n => ( ( Set.ncard { ( c , d ) : ( ( ↥ ( Finset.Icc 1 n ) ) × ( ↥ ( Finset.Icc 1 n ) ) ) | ( ∃ m : ℕ , ( ( m ^ 2 ) = ( c + d ) ) ) } ) / ( n ^ 2 ) ) ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ( p n ) * ( Real.sqrt n ) ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_1982_b3_solution ) )
```

### `putnam_1982_b4` · `PutnamBench.putnam_1982_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( ∀ ( n : ( Finset ℤ ) ) , Prop ) ) , ∀ ( _ : ∀ ( n : ( Finset ℤ ) ) , ( ( P n ) ↔ ( ( Finset.Nonempty n ) ∧ ( ∀ k : ℤ , ( ( ∏ i ∈ n , i ) ∣ ( ∏ i ∈ n , ( i + k ) ) ) ) ) ) ) , ( ( ∀ ( n : ( Finset ℤ ) ) , ∀ ( _ : ( P n ) ) , ( ( 1 ∈ n ) ∨ ( ( - 1 ) ∈ n ) ) ) ↔ ( Prod.fst PutnamBench.putnam_1982_b4_solution ) ) ∧ ( ( ∀ ( n : ( Finset ℤ ) ) , ∀ ( _ : ( P n ) ) , ∀ ( _ : ( ∀ i ∈ n , ( 0 < i ) ) ) , ( n = ( Finset.Icc 1 ( ( Finset.card n ) : ℤ ) ) ) ) ↔ ( Prod.snd PutnamBench.putnam_1982_b4_solution ) )
```

### `putnam_1982_b5` · `PutnamBench.putnam_1982_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( T : ( Set ℝ ) ) , ∀ ( _ : @Eq ( Set ℝ ) T ( ( Set.Ioi ( ( Real.exp ( Real.exp 1 ) ) : ℝ ) ) ) ) , ∀ ( S : ( ℝ → ℕ → ℝ ) ) , ∀ ( _ : ( ∀ x ∈ T , ( ( ( S x 0 ) = ( Real.exp 1 ) ) ∧ ( ∀ n : ℕ , ( ( S x ( n + 1 ) ) = ( Real.logb ( S x n ) x ) ) ) ) ) ) , ∀ ( g : ( ℝ → ℝ ) ) , ∀ x ∈ T , ∀ ( _ : ( ( ∃ L : ℝ , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( S x m ) : ℝ ) ) Filter.atTop ( nhds L ) ) ) ∧ ( ∀ t ∈ T , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( S t m ) : ℝ ) ) Filter.atTop ( nhds ( g t ) ) ) ) ) ) , ( _root_.ContinuousOn g T )
```

### `putnam_1983_b2` · `PutnamBench.putnam_1983_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( PNat → ℕ ) ) , ∀ ( _ : @Eq ( PNat → ℕ ) f ( fun n => ( Set.ncard { M : ( _root_.Multiset ℕ ) | ( ( ∀ m ∈ M , ( ∃ k : ℕ , ( m = ( 2 ^ k ) ) ) ) ∧ ( ( ∀ m ∈ M , ( ( Multiset.count m M ) ≤ 3 ) ) ∧ ( ( Multiset.sum M ) = n ) ) ) } ) ) ) , PutnamBench.putnam_1983_b2_solution ↔ ( depends_only% [ f ] ( ∃ p : ( Polynomial ℝ ) , ∀ ( n : PNat ) , ( ( Int.floor ( p ( ↑ ( ↑ n ) ) ) ) = ( f n ) ) ) )
```

### `putnam_1983_b4` · `PutnamBench.putnam_1983_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℕ → ℤ ) ) , ∀ ( a : ( ℕ → ℕ ) ) , ∀ ( _ : ( f = ( fun ( n : ℕ ) => ( n + ( Int.floor ( Real.sqrt n ) ) ) ) ) ) , ∀ ( _ : ( ( a 0 ) > 0 ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( a ( n + 1 ) ) = ( f ( a n ) ) ) ) ) , ( ∃ i : ℕ , ∃ s : ℤ , ( ( a i ) = ( s ^ 2 ) ) )
```

### `putnam_1983_b5` · `PutnamBench.putnam_1983_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( dist_fun : ( ℝ → ℝ ) ) , ∀ ( _ : @Eq ( ℝ → ℝ ) dist_fun ( fun x => ( Min.min ( x - ( Int.floor x ) ) ( ( Int.ceil x ) - x ) ) ) ) , ∀ ( _ : ( Filter.Tendsto ( fun ( N : ℕ ) => ( ( ∏ n ∈ Finset.Icc 1 N , ( ( ( 2 * n ) / ( ( 2 * n ) - 1 ) ) * ( ( 2 * n ) / ( ( 2 * n ) + 1 ) ) ) ) : ℝ ) ) Filter.atTop ( nhds ( Real.pi / 2 ) ) ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ( 1 / n ) * ( intervalIntegral ( fun ( x : ℝ ) => ( dist_fun ( n / x ) ) ) 1 n MeasureTheory.volume ) ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_1983_b5_solution ) )
```

### `putnam_1983_b6` · `PutnamBench.putnam_1983_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( α : ℂ ) , ∀ ( _ : ( ( ( ( α ^ ( ( 2 ^ n ) + 1 ) ) - 1 ) = 0 ) ∧ ( α ≠ 1 ) ) ) , ( ∃ p q : ( Polynomial ℤ ) , ( ( ( ( p α ) ^ 2 ) + ( ( q α ) ^ 2 ) ) = ( - 1 ) ) )
```

### `putnam_1984_b1` · `PutnamBench.putnam_1984_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℕ → ℤ ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n > 0 ) ) , ( ( f n ) = ( ∑ ( i : ↥ ( Set.Icc 1 n ) ) , ( Nat.factorial i ) ) ) ) ) , ( match PutnamBench.putnam_1984_b1_solution with | ( P , Q ) => ( ∀ ( n : ℕ ) , 1 ≤ n → ( ( f ( n + 2 ) ) = ( ( ( P ( n : ℝ ) ) * ( f ( n + 1 ) ) ) + ( ( Q ( n : ℝ ) ) * ( f n ) ) ) ) ) )
```

### `putnam_1984_b2` · `PutnamBench.putnam_1984_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ → ℝ ) ) , ∀ ( _ : ( ∀ ( u v : ℝ ) , ( ( f u v ) = ( ( ( u - v ) ^ 2 ) + ( ( ( Real.sqrt ( 2 - ( u ^ 2 ) ) ) - ( 9 / v ) ) ^ 2 ) ) ) ) ) , ( IsLeast { y : ℝ | ( ∃ u : ( ↥ ( Set.Ioo 0 ( Real.sqrt 2 ) ) ) , ∃ v : ℝ , ( ( v > 0 ) ∧ ( ( f u v ) = y ) ) ) } PutnamBench.putnam_1984_b2_solution )
```

### `putnam_1984_b3` · `PutnamBench.putnam_1984_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∀ ( F : Type _ ) [ Fintype F ] , ∀ ( _ : ( ( Fintype.card F ) ≥ 2 ) ) , depends_only% [ F ] ( ∃ mul : ( F → F → F ) , ∀ ( x y z : F ) , ( ∀ ( _ : ( ( mul x z ) = ( mul y z ) ) ) , ( x = y ) ) ∧ ( ( ( mul x ( mul y z ) ) ≠ ( mul ( mul x y ) z ) ) ) ) ) ↔ PutnamBench.putnam_1984_b3_solution
```

### `putnam_1984_b5` · `PutnamBench.putnam_1984_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m : ℕ ) , ∀ ( _ : ( m > 0 ) ) , ∀ ( d : ( ℕ → ℕ ) ) , ∀ ( sumbits : ( ( List ℕ ) → ℕ ) ) , ∀ ( _ : ( ∀ bits : ( List ℕ ) , ( ( sumbits bits ) = ( ∑ ( i : Fin ( List.length bits ) ) , ( Calculus.entry bits i ) ) ) ) ) , ∀ ( _ : ( ∀ k : ℕ , ( ( d k ) = ( sumbits ( Nat.digits 2 k ) ) ) ) ) , ( match PutnamBench.putnam_1984_b5_solution with | ( a , f , g ) => ( ( ( ∑ ( k : ↥ ( Set.Icc 0 ( IRStatement.natSub ( 2 ^ m ) 1 ) ) ) , ( ( ( - 1 ) ^ ( d k ) ) * ( k ^ m ) ) ) : ℝ ) = ( ( ( ( ( - 1 ) ^ m ) * ( a ^ ( f ( m : ℝ ) ) ) ) * ( Nat.factorial ( g m ) ) ) : ℝ ) ) )
```

### `putnam_1985_b1` · `PutnamBench.putnam_1985_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ( ( ( Fin ( 4 + 1 ) ) → ℤ ) → ( Polynomial ℝ ) ) ) , ∀ ( _ : @Eq ( ( ( Fin ( 4 + 1 ) ) → ℤ ) → ( Polynomial ℝ ) ) p ( fun m => ( ∏ ( i : Fin 5 ) , ( Calculus.HasVariable.x - ( m i ) ) ) ) ) , ∀ ( numnzcoeff : ( ( Polynomial ℝ ) → ℕ ) ) , ∀ ( _ : @Eq ( ( Polynomial ℝ ) → ℕ ) numnzcoeff ( fun q => ( Finset.card ( Finset.filter ( fun j => ( ( Polynomial.coeff q j ) ≠ 0 ) ) ( Finset.range ( ( Polynomial.natDegree q ) + 1 ) ) ) ) ) ) , ( ( Function.Injective PutnamBench.putnam_1985_b1_solution ) ) ∧ ( ∀ ( m : ( ( Fin ( 4 + 1 ) ) → ℤ ) ) , ∀ ( _ : ( Function.Injective m ) ) , ( ( numnzcoeff ( p PutnamBench.putnam_1985_b1_solution ) ) ≤ ( numnzcoeff ( p m ) ) ) )
```

### `putnam_1985_b2` · `PutnamBench.putnam_1985_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℕ → ( Polynomial ℕ ) ) ) , ∀ ( _ : ( ( f 0 ) = 1 ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 1 ≤ n → ( ( Polynomial.eval 0 ( f n ) ) = 0 ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( Polynomial.derivative ( f ( n + 1 ) ) ) = ( ( n + 1 ) * ( Polynomial.comp ( f n ) ( Polynomial.X + 1 ) ) ) ) ) ) , ( ( Nat.factorization ( Polynomial.eval 1 ( f 100 ) ) ) = PutnamBench.putnam_1985_b2_solution )
```

### `putnam_1985_b3` · `PutnamBench.putnam_1985_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ( ℕ → ℕ ) ) ) , ∀ ( _ : ( ∀ ( m n : ℕ ) , ( ( a m n ) > 0 ) ) ) , ∀ ( _ : ( ∀ k : ℕ , ∀ ( _ : ( k > 0 ) ) , ( ( Set.encard { ( m , n ) : ( ℕ × ℕ ) | ( ( m > 0 ) ∧ ( n > 0 ) ∧ ( ( a m n ) = k ) ) } ) = 8 ) ) ) , ( ∃ m n : ℕ , ( ( m > 0 ) ∧ ( n > 0 ) ∧ ( ( a m n ) > ( m * n ) ) ) )
```

### `putnam_1985_b5` · `PutnamBench.putnam_1985_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( _ : ( ( Calculus.integralOver ( Set.univ : Set ℝ ) ( fun x => ( Real.exp ( - ( x ^ 2 ) ) ) ) ) = ( Real.sqrt Real.pi ) ) ) , ( ( Calculus.integralOver ( Set.Ioi ( 0 : ℝ ) ) ( fun t => ( ( t ^ ( ( - ( 1 : ℝ ) ) / 2 ) ) * ( Real.exp ( ( - 1985 ) * ( t + ( t ^ ( - ( 1 : ℝ ) ) ) ) ) ) ) ) ) = PutnamBench.putnam_1985_b5_solution )
```

### `putnam_1985_b6` · `PutnamBench.putnam_1985_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( G : ( Finset ( Matrix ( Fin n ) ( Fin n ) ℝ ) ) ) , ∀ ( _ : ( ( ∀ g ∈ G , ∀ h ∈ G , ( ( g * h ) ∈ G ) ) ∧ ( ( 1 ∈ G ) ∧ ( ∀ g ∈ G , ( ∃ h ∈ G , ( ( g * h ) = 1 ) ) ) ) ) ) , ∀ ( _ : ( ( ∑ M ∈ G , ( Matrix.trace M ) ) = 0 ) ) , ( ( ∑ M ∈ G , M ) = 0 )
```

### `putnam_1986_b1` · `PutnamBench.putnam_1986_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( b h : ℝ ) , ∀ ( _ : ( ( b > 0 ) ∧ ( h > 0 ) ∧ ( ( ( b ^ 2 ) + ( h ^ 2 ) ) = ( 2 ^ 2 ) ) ) ) , ∀ ( _ : ( ( b * h ) = ( ( 0.5 * b ) * ( 1 - ( h / 2 ) ) ) ) ) , ( h = PutnamBench.putnam_1986_b1_solution )
```

### `putnam_1986_b2` · `PutnamBench.putnam_1986_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { T : ( ℂ × ( ℂ × ℂ )) | ( ∃ x y z : ℂ , ( ( T = ( ( x - y ) , ( y - z ) , ( z - x ) ) ) ∧ ( ( ( ( x * ( x - 1 ) ) + ( ( 2 * y ) * z ) ) = ( ( y * ( y - 1 ) ) + ( ( 2 * z ) * x ) ) ) ∧ ( ( ( y * ( y - 1 ) ) + ( ( 2 * z ) * x ) ) = ( ( z * ( z - 1 ) ) + ( ( 2 * x ) * y ) ) ) ) ) ) } = PutnamBench.putnam_1986_b2_solution )
```

### `putnam_1986_b3` · `PutnamBench.putnam_1986_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n p : ℕ ) , ∀ ( _ : ( ( n > 0 ) ∧ ( p > 0 ) ) ) , ∀ ( _ : ( Nat.Prime p ) ) , ∀ ( cong : ( ∀ ( f g : ( Polynomial ℤ ) ) ( m : ℤ ) , Prop ) ) , ∀ ( _ : ∀ ( f g : ( Polynomial ℤ ) ) ( m : ℤ ) , ( ( cong f g m ) ↔ ( ∀ i : ℕ , ( m ∣ ( Polynomial.coeff ( f - g ) i ) ) ) ) ) , ∀ ( f g h r s : ( Polynomial ℤ ) ) , ∀ ( _ : ( cong ( ( r * f ) + ( s * g ) ) 1 p ) ) , ∀ ( _ : ( cong ( f * g ) h p ) ) , ( ∃ F G : ( Polynomial ℤ ) , ( ( cong F f p ) ∧ ( ( cong G g p ) ∧ ( cong ( F * G ) h ( p ^ n ) ) ) ) )
```

### `putnam_1986_b4` · `PutnamBench.putnam_1986_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( G : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ r : ℝ , ( ∃ m n : ℤ , ( ( G r ) = ( abs ( r - ( Real.sqrt ( ( m ^ 2 ) + ( 2 * ( n ^ 2 ) ) ) ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ r : ℝ , ( ∀ ( m n : ℤ ) , ( ( G r ) ≤ ( abs ( r - ( Real.sqrt ( ( m ^ 2 ) + ( 2 * ( n ^ 2 ) ) ) ) ) ) ) ) ) ) , ( ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( G x ) : ℝ ) ) Filter.atTop ( nhds 0 ) ) ↔ PutnamBench.putnam_1986_b4_solution )
```

### `putnam_1986_b5` · `PutnamBench.putnam_1986_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( MvPolynomial ( Fin 3 ) ℝ ) ) , ∀ ( perms : ( Set ( Set ( MvPolynomial ( Fin 3 ) ℝ ) ) ) ) , ∀ ( _ : ( f = ( ( ( ( ( MvPolynomial.X 0 ) ^ 2 ) + ( ( MvPolynomial.X 1 ) ^ 2 ) ) + ( ( MvPolynomial.X 2 ) ^ 2 ) ) + ( ( ( MvPolynomial.X 0 ) * ( MvPolynomial.X 1 ) ) * ( MvPolynomial.X 2 ) ) ) ) ) , ∀ ( _ : ( perms = { { ( MvPolynomial.X 0 ) , ( MvPolynomial.X 1 ) , ( MvPolynomial.X 2 ) } , { ( MvPolynomial.X 0 ) , ( - ( MvPolynomial.X 1 ) ) , ( - ( MvPolynomial.X 2 ) ) } , { ( - ( MvPolynomial.X 0 ) ) , ( MvPolynomial.X 1 ) , ( - ( MvPolynomial.X 2 ) ) } , { ( - ( MvPolynomial.X 0 ) ) , ( - ( MvPolynomial.X 1 ) ) , ( MvPolynomial.X 2 ) } } ) ) , PutnamBench.putnam_1986_b5_solution ↔ ( ∀ ( pqr : ( ( Fin 3 ) → ( MvPolynomial ( Fin 3 ) ℝ ) ) ) , ∀ ( _ : ( ∀ xyz : ( ( Fin 3 ) → ℝ ) , ( ( f ( fun i => ( ( MvPolynomial.eval xyz ) ( pqr i ) ) ) ) = ( f xyz ) ) ) ) , ( { ( pqr 0 ) , ( pqr 1 ) , ( pqr 2 ) } ∈ perms ) )
```

### `putnam_1986_b6` · `PutnamBench.putnam_1986_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( F : Type _ ) [ _root_.Field F ] , ∀ ( A B C D : ( Matrix ( Fin n ) ( Fin n ) F ) ) , ∀ ( _ : ( ( Matrix.IsSymm ( A * ( Matrix.transpose B ) ) ) ∧ ( Matrix.IsSymm ( C * ( Matrix.transpose D ) ) ) ) ) , ∀ ( _ : ( ( ( A * ( Matrix.transpose D ) ) - ( B * ( Matrix.transpose C ) ) ) = 1 ) ) , ( ( ( ( Matrix.transpose A ) * D ) - ( ( Matrix.transpose C ) * B ) ) = 1 )
```

### `putnam_1987_b1` · `PutnamBench.putnam_1987_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( intervalIntegral ( fun ( x : ℝ ) => ( ( Real.sqrt ( Real.log ( 9 - x ) ) ) / ( ( Real.sqrt ( Real.log ( 9 - x ) ) ) + ( Real.sqrt ( Real.log ( x + 3 ) ) ) ) ) ) 2 4 MeasureTheory.volume ) = PutnamBench.putnam_1987_b1_solution )
```

### `putnam_1987_b2` · `PutnamBench.putnam_1987_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( r s : ℕ ) , ( ∀ ( t : ℕ ) , ( r + s ) ≤ t → ( ( ( ∑ ( i : ↥ ( Finset.range ( s + 1 ) ) ) , ( ( Nat.choose s i ) / ( Nat.choose t ( r + i ) ) ) ) : ℚ ) = ( ( ( t + 1 ) / ( ( ( t + 1 ) - s ) * ( Nat.choose ( IRStatement.natSub t s ) r ) ) ) : ℚ ) ) )
```

### `putnam_1987_b3` · `PutnamBench.putnam_1987_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( F : Type _ ) [ _root_.Field F ] , ∀ ( _ : ( ( ( 1 : F ) + 1 ) ≠ 0 ) ) , ( { ( x , y ) : ( F × F ) | ( ( ( x ^ 2 ) + ( y ^ 2 ) ) = 1 ) } = ( ( { ( 1 , 0 ) } ) ∪ { p : ( F × F ) | ( ∃ r ∈ { r' : F | ( ( r' ^ 2 ) ≠ ( - 1 ) ) } , ( ( ( ( ( r ^ 2 ) - 1 ) / ( ( r ^ 2 ) + 1 ) ) , ( ( 2 * r ) / ( ( r ^ 2 ) + 1 ) ) ) = p ) ) } ) )
```

### `putnam_1987_b4` · `PutnamBench.putnam_1987_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ( ℕ → ℝ ) ) , ∀ ( y : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( ( x 1 ) , ( y 1 ) ) = ( 0.8 , 0.6 ) ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 1 ≤ n → ( ( x ( n + 1 ) ) = ( ( ( x n ) * ( Real.cos ( y n ) ) ) - ( ( y n ) * ( Real.sin ( y n ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 1 ≤ n → ( ( y ( n + 1 ) ) = ( ( ( x n ) * ( Real.sin ( y n ) ) ) + ( ( y n ) * ( Real.cos ( y n ) ) ) ) ) ) ) , ( match PutnamBench.putnam_1987_b4_solution with | ( existsx , limx , existsy , limy ) => ( ( ∀ ( _ : ( ∃ c : ℝ , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( x m ) : ℝ ) ) Filter.atTop ( nhds c ) ) ) ) , existsx ) ∧ ( ( ∀ ( _ : existsx ) , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( x m ) : ℝ ) ) Filter.atTop ( nhds limx ) ) ) ∧ ( ( ∀ ( _ : ( ∃ c : ℝ , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( y m ) : ℝ ) ) Filter.atTop ( nhds c ) ) ) ) , existsy ) ∧ ( ∀ ( _ : existsy ) , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( y m ) : ℝ ) ) Filter.atTop ( nhds limy ) ) ) ) ) ) )
```

### `putnam_1987_b5` · `PutnamBench.putnam_1987_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( M : ( Matrix ( Fin ( 2 * n ) ) ( Fin n ) ℂ ) ) , ∀ ( _ : ( ∀ z : ( Matrix ( Fin 1 ) ( Fin ( 2 * n ) ) ℂ ) , ( ∀ ( _ : ( ( z * M ) = 0 ) ) , ∀ ( _ : ( ¬ ( ( ∀ i : ( Fin ( 2 * n ) ) , ( ( z 0 i ) = 0 ) ) ) ) ) , ( ∃ i : ( Fin ( 2 * n ) ) , ( ( Complex.im ( z 0 i ) ) ≠ 0 ) ) ) ) ) , ∀ ( r : ( Matrix ( Fin ( 2 * n ) ) ( Fin 1 ) ℝ ) ) , depends_only% [ n , M , r ] ( ∃ w : ( Matrix ( Fin n ) ( Fin 1 ) ℂ ) , ∀ ( i : ( Fin ( 2 * n ) ) ) , ( ( Complex.re ( ( M * w ) i 0 ) ) = ( r i 0 ) ) )
```

### `putnam_1987_b6` · `PutnamBench.putnam_1987_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ℕ ) , ∀ ( F : Type _ ) [ _root_.Field F ] [ Fintype F ] , ∀ ( S : ( Set F ) ) , ∀ ( _ : ( ( _root_.Odd p ) ∧ ( Nat.Prime p ) ) ) , ∀ ( _ : ( ( Fintype.card F ) = ( p ^ 2 ) ) ) , ∀ ( _ : ( ∀ x ∈ S , ( x ≠ 0 ) ) ) , ∀ ( _ : ( ( Set.ncard S ) = ( Calculus.divDown ( ( p ^ 2 ) - 1 ) 2 ) ) ) , ∀ ( _ : ( ∀ a : F , ∀ ( _ : ( a ≠ 0 ) ) , ( Xor' ( a ∈ S ) ( ( - a ) ∈ S ) ) ) ) , ( _root_.Even ( Set.ncard ( S ∩ { x : F | ( ∃ a ∈ S , ( x = ( 2 * a ) ) ) } ) ) )
```

### `putnam_1988_b1` · `PutnamBench.putnam_1988_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℤ ) , ∀ ( _ : ( a ≥ 2 ) ) , ∀ ( b : ℤ ) , ∀ ( _ : ( b ≥ 2 ) ) , ( ∃ x y z : ℤ , ( ( x > 0 ) ∧ ( y > 0 ) ∧ ( z > 0 ) ∧ ( ( a * b ) = ( ( ( ( x * y ) + ( x * z ) ) + ( y * z ) ) + 1 ) ) ) )
```

### `putnam_1988_b2` · `PutnamBench.putnam_1988_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∀ ( x y : ℝ ) , ∀ ( _ : ( ( y ≥ 0 ) ∧ ( ( y * ( y + 1 ) ) ≤ ( ( x + 1 ) ^ 2 ) ) ) ) , ( ( y * ( y - 1 ) ) ≤ ( x ^ 2 ) ) ) ↔ PutnamBench.putnam_1988_b2_solution
```

### `putnam_1988_b3` · `PutnamBench.putnam_1988_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( r : ( ℤ → ℝ ) ) , ∀ ( _ : ( ∀ n : ℤ , ∀ ( _ : ( n ≥ 1 ) ) , ( ( ∃ c d : ℤ , ( ( ( c ≥ 0 ) ∧ ( d ≥ 0 ) ) ∧ ( ( ( c + d ) = n ) ∧ ( ( r n ) = ( abs ( c - ( d * ( Real.sqrt 3 ) ) ) ) ) ) ) ) ∧ ( ∀ ( c d : ℤ ) , ( ∀ ( _ : ( ( c ≥ 0 ) ∧ ( d ≥ 0 ) ∧ ( ( c + d ) = n ) ) ) , ( ( abs ( c - ( d * ( Real.sqrt 3 ) ) ) ) ≥ ( r n ) ) ) ) ) ) ) , ( IsLeast { g : ℝ | ( ( g > 0 ) ∧ ( ∀ n : ℤ , ∀ ( _ : ( n ≥ 1 ) ) , ( ( r n ) ≤ g ) ) ) } PutnamBench.putnam_1988_b3_solution )
```

### `putnam_1988_b4` · `PutnamBench.putnam_1988_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℝ ) ) , ∀ ( IsPosConv : ( ∀ ( a' : ( ℕ → ℝ ) ) , Prop ) ) , ∀ ( _ : ∀ ( a' : ( ℕ → ℝ ) ) , ( ( IsPosConv a' ) ↔ ( ( ∀ ( n : ℕ ) , 1 ≤ n → ( ( a' n ) > 0 ) ) ∧ ( ∃ s : ℝ , ( Filter.Tendsto ( fun ( N : ℕ ) => ( ( ∑ ( n : ↥ ( Set.Icc 1 N ) ) , ( a' n ) ) : ℝ ) ) Filter.atTop ( nhds s ) ) ) ) ) ) , ∀ ( _ : ( IsPosConv a ) ) , ( IsPosConv ( fun n => ( ( a n ) ^ ( ( n : ℝ ) / ( n + 1 ) ) ) ) )
```

### `putnam_1988_b5` · `PutnamBench.putnam_1988_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( «Mₙ» : ( Matrix ( Fin ( ( 2 * n ) + 1 ) ) ( Fin ( ( 2 * n ) + 1 ) ) ℝ ) ) , ∀ ( _ : ( ∀ ( i j : ( Fin ( ( 2 * n ) + 1 ) ) ) , ( ( «Mₙ» i j ) = ( - ( «Mₙ» j i ) ) ) ) ) , ∀ ( _ : ( ∀ ( i j : ( Fin ( ( 2 * n ) + 1 ) ) ) , ( ∀ ( _ : ( ( ( 1 : ℤ ) ≤ ( ( i - j ) : ℤ ) ) ∧ ( ( ( i - j ) : ℤ ) ≤ ( n : ℤ ) ) ) ) , ( ( «Mₙ» i j ) = 1 ) ) ) ) , ∀ ( _ : ( ∀ ( i j : ( Fin ( ( 2 * n ) + 1 ) ) ) , ( ∀ ( _ : ( ( ( i - j ) : ℤ ) > ( n : ℤ ) ) ) , ( ( «Mₙ» i j ) = ( - 1 ) ) ) ) ) , ( ( Matrix.rank «Mₙ» ) = ( PutnamBench.putnam_1988_b5_solution n ) )
```

### `putnam_1988_b6` · `PutnamBench.putnam_1988_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( trinums : _ ) , ∀ ( _ : trinums = { t : ℤ | ( ∃ n : ℤ , ( ( t ≥ 0 ) ∧ ( t = ( Calculus.divDown ( n * ( n + 1 ) ) 2 ) ) ) ) } ) , ( ( Set.encard { ( m , n ) : ( ℤ × ℤ ) | ( ∀ t : ℤ , ∀ ( _ : ( t > 0 ) ) , ( ( ( ( m * t ) + n ) ∈ trinums ) ↔ ( t ∈ trinums ) ) ) } ) = ⊤ )
```

### `putnam_1989_b1` · `PutnamBench.putnam_1989_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( square Scloser perimeter : ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , let K := ( Calculus.area Scloser ) ; let U := ( Calculus.area square ) ; ∀ ( center : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∀ ( _ : ( square = { p : ( EuclideanSpace ℝ ( Fin 2 ) ) | ( ∀ i : ( Fin 2 ) , ( ( p i ) ∈ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) } ) ) , ∀ ( _ : ( perimeter = { p ∈ square | ( ( ( p 0 ) = 0 ) ∨ ( ( ( p 0 ) = 1 ) ∨ ( ( ( p 1 ) = 0 ) ∨ ( ( p 1 ) = 1 ) ) ) ) } ) ) , ∀ ( _ : ( center = ( WithLp.toLp 2 ( fun _ => ( 1 / 2 ) ) ) ) ) , ∀ ( _ : ( Scloser = { p ∈ square | ( ∀ q ∈ perimeter , ( ( Dist.dist p center ) < ( Dist.dist p q ) ) ) } ) ) , ( match PutnamBench.putnam_1989_b1_solution with | ( a , b , c , d ) => ( ( b > 0 ) ∧ ( d > 0 ) ∧ ( ( ¬ ( ∃ n : ℤ , ( ( n ^ 2 ) = b ) ) ) ∧ ( ( K / U ) = ( ( ( a * ( Real.sqrt b ) ) + c ) / d ) ) ) ) )
```

### `putnam_1989_b2` · `PutnamBench.putnam_1989_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∀ ( S : Type _ ) [ _root_.Nonempty S ] , ∀ [ _root_.Semigroup S ] , ∀ [ _root_.IsCancelMul S ] , ∀ ( _ : ( ∀ a : S , ( Set.Finite { s : S | ( ∃ n : ℕ , ( ( Nat.iterate ( fun t => ( a * t ) ) n a ) = s ) ) } ) ) ) , depends_only% [ S ] ( ∃ e : S , ∀ ( x : S ) , ( ( ( e * x ) = x ) ) ∧ ( ( ( ( x * e ) = x ) ) ∧ ( ( ∃ y : S , ( ( ( x * y ) = e ) ∧ ( ( y * x ) = e ) ) ) ) ) ) ) ↔ PutnamBench.putnam_1989_b2_solution
```

### `putnam_1989_b3` · `PutnamBench.putnam_1989_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( Differentiable ℝ f ) ) , ∀ ( _ : ( ∀ x : ℝ , ∀ ( _ : ( x > 0 ) ) , ( ( ( deriv ( f : ℝ → _ ) ) x ) = ( ( ( - 3 ) * ( f x ) ) + ( 6 * ( f ( 2 * x ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ∀ ( _ : ( x ≥ 0 ) ) , ( ( abs ( f x ) ) ≤ ( Real.exp ( - ( Real.sqrt x ) ) ) ) ) ) , ∀ ( «μ» : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( «μ» n ) = ( Calculus.integralOver ( Set.Ioi ( 0 : ℝ ) ) ( fun x => ( ( x ^ n ) * ( f x ) ) ) ) ) ) ) , ( ( ∀ n : ℕ , ( ( «μ» n ) = ( PutnamBench.putnam_1989_b3_solution n ( «μ» 0 ) ) ) ) ) ∧ ( ( ( ∃ L : ℝ , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ( ( «μ» n ) * ( 3 ^ n ) ) / ( Nat.factorial n ) ) : ℝ ) ) Filter.atTop ( nhds L ) ) ) ) ∧ ( ∀ ( _ : ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ( ( «μ» n ) * ( 3 ^ n ) ) / ( Nat.factorial n ) ) : ℝ ) ) Filter.atTop ( nhds 0 ) ) ) , ( ( «μ» 0 ) = 0 ) ) )
```

### `putnam_1989_b4` · `PutnamBench.putnam_1989_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∃ S : Type _ , ( ( _root_.Countable S ) ) ∧ ( ( ( Infinite S ) ) ∧ ( ( ∃ C : ( Set ( Set S ) ) , ( ( ¬ ( Set.Countable C ) ) ) ∧ ( ( ( ∀ R ∈ C , ( R ≠ ∅ ) ) ) ∧ ( ∀ A ∈ C , ∀ B ∈ C , ∀ ( _ : ( A ≠ B ) ) , ( Set.Finite ( A ∩ B ) ) ) ) ) ) ) ) ) ↔ PutnamBench.putnam_1989_b4_solution
```

### `putnam_1989_b6` · `PutnamBench.putnam_1989_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ [ _root_.NeZero n ] , ∀ ( I : ( ( ( Fin n ) → ℝ ) → ( ( Fin ( ( n + 1 ) + 1 ) ) → ℝ ) ) ) , ∀ ( _ : ( ∀ x : ( ( Fin n ) → ℝ ) , ( ( I x ) = ( Fin.cons 0 ( Fin.snoc x 1 ) ) ) ) ) , ∀ ( X : ( Set ( ( Fin n ) → ℝ ) ) ) , ∀ ( _ : ( ∀ x : ( ( Fin n ) → ℝ ) , ( ( x ∈ X ) ↔ ( ( 0 < ( x 0 ) ) ∧ ( ( ( x ( Calculus.negMod ( 1 : Fin n ) ) ) < 1 ) ∧ ( _root_.StrictMono x ) ) ) ) ) ) , ∀ ( S : ( ( ℝ → ℝ ) → ( ( Fin ( ( n + 1 ) + 1 ) ) → ℝ ) → ℝ ) ) , ∀ ( _ : ( ∀ f : ( ℝ → ℝ ) , ( ∀ x : ( ( Fin ( ( n + 1 ) + 1 ) ) → ℝ ) , ( ( S f x ) = ( ∑ ( i : Fin ( n + 1 ) ) , ( ( ( x ( Fin.succ i ) ) - ( x ( Fin.castSucc i ) ) ) * ( f ( x ( Fin.succ i ) ) ) ) ) ) ) ) ) , ( ∃ P : ( Polynomial ℝ ) , ( ( ( Polynomial.degree P ) = n ) ) ∧ ( ( ( ∀ t ∈ ( Set.Icc ( 0 : ℝ ) 1 ) , ( ( P t ) ∈ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) ) ∧ ( ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ( f 1 ) = 0 ) ) , ∀ ( _ : ( _root_.ContinuousOn f ( Set.Icc ( 0 : ℝ ) 1 ) ) ) , ( ( MeasureTheory.integral ( ProbabilityTheory.cond MeasureTheory.MeasureSpace.volume X ) ( fun x => ( S f ( I x ) ) ) ) = ( intervalIntegral ( fun ( t : ℝ ) => ( ( f t ) * ( P t ) ) ) 0 1 MeasureTheory.volume ) ) ) ) )
```

Grammar regression for Decade1980B: 4994/4994 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## Decade1990A

SHA-256 of the checked page: `85e580db97b35ffb42fb58332fda6effaf50e4cf1794f650909ce5253909050b`
SHA-256 of the Lean files that declare its statements: `e068b8d568d932a9320ac0b67626e93f0c33ac85ecbae1ed144a9da6d8fd9c1e`

### `putnam_1990_a1` · `PutnamBench.putnam_1990_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( T : ( ℕ → ℤ ) ) , ∀ ( _ : ( ( ( T 0 ) = 2 ) ∧ ( ( ( T 1 ) = 3 ) ∧ ( ( T 2 ) = 6 ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( T ( n + 3 ) ) = ( ( ( ( n + 7 ) * ( T ( n + 2 ) ) ) - ( ( 4 * ( n + 3 ) ) * ( T ( n + 1 ) ) ) ) + ( ( ( 4 * n ) + 4 ) * ( T n ) ) ) ) ) ) , ( T = ( ( Prod.fst PutnamBench.putnam_1990_a1_solution ) + ( Prod.snd PutnamBench.putnam_1990_a1_solution ) ) )
```

### `putnam_1990_a2` · `PutnamBench.putnam_1990_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( numform : ( ∀ ( x : ℝ ) , Prop ) ) , ∀ ( _ : ∀ ( x : ℝ ) , ( ( numform x ) ↔ ( ∃ n m : ℕ , ( x = ( ( n ^ ( ( 1 : ℝ ) / 3 ) ) - ( m ^ ( ( 1 : ℝ ) / 3 ) ) ) ) ) ) ) , PutnamBench.putnam_1990_a2_solution ↔ ( ( ∃ s : ( ℕ → ℝ ) , ( ( ∀ i : ℕ , ( numform ( s i ) ) ) ) ∧ ( ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( s m ) : ℝ ) ) Filter.atTop ( nhds ( Real.sqrt 2 ) ) ) ) ) )
```

### `putnam_1990_a4` · `PutnamBench.putnam_1990_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( InfSet.sInf { n : ℕ | ( ∃ S : ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ( ( ( Set.encard S ) = n ) ∧ ( ∀ Q : ( EuclideanSpace ℝ ( Fin 2 ) ) , ( ∃ P ∈ S , ( _root_.Irrational ( Dist.dist P Q ) ) ) ) ) ) } ) = PutnamBench.putnam_1990_a4_solution )
```

### `putnam_1990_a5` · `PutnamBench.putnam_1990_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
PutnamBench.putnam_1990_a5_solution ↔ ( ∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 1 ) ) , ∀ ( A B : ( Matrix ( Fin n ) ( Fin n ) ℝ ) ) , ∀ ( _ : ( ( ( ( A * B ) * A ) * B ) = 0 ) ) , ( ( ( ( B * A ) * B ) * A ) = 0 ) )
```

### `putnam_1990_a6` · `PutnamBench.putnam_1990_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( Finset.card ( Finset.filter ( fun ( ( S , T ) : ( ( Finset ( ↥ ( Calculus.numbersFrom 1 10 ) ) ) × ( Finset ( ↥ ( Calculus.numbersFrom 1 10 ) ) ) ) ) => ( ( ∀ s ∈ S , ( ( Finset.card T ) < s ) ) ∧ ( ∀ t ∈ T , ( ( Finset.card S ) < t ) ) ) ) Finset.univ ) ) = PutnamBench.putnam_1990_a6_solution )
```

### `putnam_1991_a2` · `PutnamBench.putnam_1991_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : 1 ≤ n ) , PutnamBench.putnam_1991_a2_solution ↔ ( ( ∃ A B : ( Matrix ( Fin n ) ( Fin n ) ℝ ) , ( ( A ≠ B ) ∧ ( ( ( A ^ 3 ) = ( B ^ 3 ) ) ∧ ( ( ( ( A ^ 2 ) * B ) = ( ( B ^ 2 ) * A ) ) ∧ ( Nonempty ( Invertible ( ( A ^ 2 ) + ( B ^ 2 ) ) ) ) ) ) ) ) )
```

### `putnam_1991_a3` · `PutnamBench.putnam_1991_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ( Polynomial ℝ ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( n = ( Polynomial.degree p ) ) ) , ∀ ( _ : ( n ≥ 2 ) ) , ( p ∈ PutnamBench.putnam_1991_a3_solution ) ↔ ( ( ∃ r : ( ℕ → ℝ ) , ( ( ∀ i : ( Fin ( IRStatement.natSub n 1 ) ) , ( ( r i ) < ( r ( i + 1 ) ) ) ) ) ∧ ( ( ( ∀ i : ( Fin n ) , ( ( p ( r i ) ) = 0 ) ) ) ∧ ( ( ∀ i : ( Fin ( IRStatement.natSub n 1 ) ) , ( ( Polynomial.eval ( ( ( r i ) + ( r ( i + 1 ) ) ) / 2 ) ( Polynomial.derivative p ) ) = 0 ) ) ) ) ) )
```

### `putnam_1991_a4` · `PutnamBench.putnam_1991_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∃ c : ( ℕ → ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∃ r : ( ℕ → ℝ ) , ( ( ¬ ( ∃ p : ( EuclideanSpace ℝ ( Fin 2 ) ) , ( _root_.MapClusterPt p Filter.atTop c ) ) ) ) ∧ ( ( ( Summable ( fun ( i : ℕ ) => ( ( ( r i ) ^ 2 ) : ℝ ) ) ) ) ∧ ( ∀ ( L : ( _root_.AffineSubspace ℝ ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ∀ ( _ : ( ( Module.finrank ℝ ( AffineSubspace.direction L ) ) = 1 ) ) , ( ∃ i : ℕ , ( Set.Nonempty ( L ∩ ( Metric.closedBall ( c i ) ( r i ) ) ) ) ) ) ) ) ) ↔ PutnamBench.putnam_1991_a4_solution
```

### `putnam_1991_a5` · `PutnamBench.putnam_1991_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) → ℝ ) ) , ∀ ( _ : ( ∀ y : ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) , ( ( f y ) = ( Calculus.integralOver ( Set.Ioo 0 y ) ( fun x => ( Real.sqrt ( ( x ^ 4 ) + ( ( y - ( y ^ 2 ) ) ^ 2 ) ) ) ) ) ) ) ) , ( _root_.IsGreatest ( Set.image f ( Set.Icc 0 1 ) ) PutnamBench.putnam_1991_a5_solution )
```

### `putnam_1991_a6` · `PutnamBench.putnam_1991_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( nabsum : ( ℕ → ( ℕ × ( ℕ → ℕ ) ) → Prop ) ) , ∀ ( agt bge bg1 bg2 : ( ( ℕ × ( ℕ → ℕ ) ) → Prop ) ) , ∀ ( A g B : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 1 ≤ n → ( ∀ ab : ( ℕ × ( ℕ → ℕ ) ) , ( ( nabsum n ab ) ↔ ( ( ( Prod.fst ab ) ≥ 1 ) ∧ ( ( ∀ ( i : ℕ ) , i < ( Prod.fst ab ) → ( ( ( Prod.snd ab ) i ) > 0 ) ) ∧ ( ( ∀ ( i : ℕ ) , ( Prod.fst ab ) ≤ i → ( ( ( Prod.snd ab ) i ) = 0 ) ) ∧ ( ( ∑ ( i : Fin ( Prod.fst ab ) ) , ( ( Prod.snd ab ) i ) ) = n ) ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 1 ≤ n → ( ( A n ) = ( Set.encard { a : ( ℕ × ( ℕ → ℕ ) ) | ( ∀ ( _ : ( ( nabsum n a ) ∧ ( ( ∀ i : ( Fin ( IRStatement.natSub ( Prod.fst a ) 2 ) ) , ( ( ( Prod.snd a ) i ) > ( ( ( Prod.snd a ) ( i + 1 ) ) + ( ( Prod.snd a ) ( i + 2 ) ) ) ) ) ∧ ( 1 < ( Prod.fst a ) ) ) ) ) , ( ( ( Prod.snd a ) ( IRStatement.natSub ( Prod.fst a ) 2 ) ) > ( ( Prod.snd a ) ( IRStatement.natSub ( Prod.fst a ) 1 ) ) ) ) } ) ) ) ) , ∀ ( _ : ( ( ( g 0 ) = 1 ) ∧ ( ( ( g 1 ) = 2 ) ∧ ( ∀ ( j : ℕ ) , 2 ≤ j → ( ( g j ) = ( ( ( g ( IRStatement.natSub j 1 ) ) + ( g ( IRStatement.natSub j 2 ) ) ) + 1 ) ) ) ) ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 1 ≤ n → ( ( B n ) = ( Set.encard { b : ( ℕ × ( ℕ → ℕ ) ) | ( ( nabsum n b ) ∧ ( ( ∀ i : ( Fin ( IRStatement.natSub ( Prod.fst b ) 1 ) ) , ( ( ( Prod.snd b ) i ) ≥ ( ( Prod.snd b ) ( i + 1 ) ) ) ) ∧ ( ( ∀ i : ( Fin ( Prod.fst b ) ) , ( ∃ j : ℕ , ( ( ( Prod.snd b ) i ) = ( g j ) ) ) ) ∧ ( ∃ k : ℕ , ( ( ( ( Prod.snd b ) 0 ) = ( g k ) ) ∧ ( ∀ j : ℕ , ∀ ( _ : ( j ≤ k ) ) , ( ∃ i : ( Fin ( Prod.fst b ) ) , ( ( ( Prod.snd b ) i ) = ( g j ) ) ) ) ) ) ) ) ) } ) ) ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 1 ) ) , ( ( A n ) = ( B n ) )
```

### `putnam_1992_a1` · `PutnamBench.putnam_1992_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℤ → ℤ ) ) , ( f = ( fun ( n : ℤ ) => ( 1 - n ) ) ) ↔ ( ( ( ∀ n : ℤ , ( ( f ( f n ) ) = n ) ) ) ∧ ( ( ( ∀ n : ℤ , ( ( f ( ( f ( n + 2 ) ) + 2 ) ) = n ) ) ) ∧ ( ( ( f 0 ) = 1 ) ) ) )
```

### `putnam_1992_a2` · `PutnamBench.putnam_1992_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( C : ( ℝ → ℝ ) ) , ∀ ( _ : @Eq ( ℝ → ℝ ) C ( fun α => ( _root_.taylorCoeffWithin ( fun x => ( ( 1 + x ) ^ α ) ) 1992 ( Set.univ : Set ℝ ) 0 ) ) ) , ( ( intervalIntegral ( fun ( y : ℝ ) => ( ( C ( ( - y ) - 1 ) ) * ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) 1992 , ( 1 / ( y + k ) ) ) ) ) 0 1 MeasureTheory.volume ) = PutnamBench.putnam_1992_a2_solution )
```

### `putnam_1992_a3` · `PutnamBench.putnam_1992_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m : ℕ ) , ∀ ( _ : ( m > 0 ) ) , ∀ ( S : ( Set ( ℕ × ( ℕ × ℕ )) ) ) , ∀ ( _ : ( ∀ ( n x y : ℕ ) , ( ( ( n , x , y ) ∈ S ) ↔ ( ( n > 0 ) ∧ ( x > 0 ) ∧ ( y > 0 ) ∧ ( ( Nat.Coprime n m ) ∧ ( ( ( ( x ^ 2 ) + ( y ^ 2 ) ) ^ m ) = ( ( x * y ) ^ n ) ) ) ) ) ) ) , ( S = ( PutnamBench.putnam_1992_a3_solution m ) )
```

### `putnam_1992_a4` · `PutnamBench.putnam_1992_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ContDiff ℝ ⊤ f ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n > 0 ) ) , ( ( f ( 1 / n ) ) = ( ( n ^ 2 ) / ( ( n ^ 2 ) + 1 ) ) ) ) ) , ∀ ( k : ℕ ) , ∀ ( _ : ( k > 0 ) ) , ( ( ( iteratedDeriv k ( f : ℝ → _ ) ) 0 ) = ( PutnamBench.putnam_1992_a4_solution k ) )
```

### `putnam_1992_a5` · `PutnamBench.putnam_1992_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℕ ) ) , ∀ ( _ : @Eq ( ℕ → ℕ ) a ( fun n => ( if ir_h : ( _root_.Even ( Set.ncard { i : ( Fin ( List.length ( Nat.digits 2 n ) ) ) | ( ( Calculus.entry ( Nat.digits 2 n ) i ) = 1 ) } ) ) then 0 else 1 ) ) ) , ( ¬ ( ∃ k : ℕ , ( ( k > 0 ) ∧ ( ∃ m : ℕ , ( ( m > 0 ) ∧ ( ∀ j : ℕ , ∀ ( _ : ( j ≤ ( IRStatement.natSub m 1 ) ) ) , ( ( ( a ( k + j ) ) = ( a ( ( k + m ) + j ) ) ) ∧ ( ( a ( ( k + m ) + j ) ) = ( a ( ( k + ( 2 * m ) ) + j ) ) ) ) ) ) ) ) ) )
```

### `putnam_1993_a1` · `PutnamBench.putnam_1993_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( 0 < PutnamBench.putnam_1993_a1_solution ) ∧ ( PutnamBench.putnam_1993_a1_solution < ( ( 4 * ( Real.sqrt 2 ) ) / 9 ) ) ∧ ( ( Calculus.integralOver ( Set.Ioo ( 0 : ℝ ) ( ( Real.sqrt 2 ) / 3 ) ) ( fun x => ( Max.max ( PutnamBench.putnam_1993_a1_solution - ( ( 2 * x ) - ( 3 * ( x ^ 3 ) ) ) ) 0 ) ) ) = ( Calculus.integralOver ( Set.Ioo ( 0 : ℝ ) ( ( Real.sqrt 6 ) / 3 ) ) ( fun x => ( Max.max ( ( ( 2 * x ) - ( 3 * ( x ^ 3 ) ) ) - PutnamBench.putnam_1993_a1_solution ) 0 ) ) ) ) )
```

### `putnam_1993_a2` · `PutnamBench.putnam_1993_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( x n ) ≠ 0 ) ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 1 ≤ n → ( ( ( ( x n ) ^ 2 ) - ( ( x ( IRStatement.natSub n 1 ) ) * ( x ( n + 1 ) ) ) ) = 1 ) ) ) , depends_only% [ x ] ( ∃ a : ℝ , ∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 1 ) ) , ( ( x ( n + 1 ) ) = ( ( a * ( x n ) ) - ( x ( IRStatement.natSub n 1 ) ) ) ) )
```

### `putnam_1993_a3` · `PutnamBench.putnam_1993_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( c : ( ℕ → ( ℕ → ℕ ) ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 1 ≤ n → ( ∀ ( m : ℕ ) , 1 ≤ m → ( ( c n m ) = ( Set.encard { f : ( ( Finset ( Fin n ) ) → ( Fin m ) ) | ( ∀ ( A B : ( Finset ( Fin n ) ) ) , ( ( f ( A ∩ B ) ) = ( Min.min ( f A ) ( f B ) ) ) ) } ) ) ) ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 1 ) ) , ∀ ( m : ℕ ) , ∀ ( _ : ( m ≥ 1 ) ) , ( ( ( c n m ) : ℤ ) = ( ( ∑' ( j : ↥ ( Calculus.numbersFrom 1 m ) ) , ( j ^ n ) ) : ℤ ) )
```

### `putnam_1993_a4` · `PutnamBench.putnam_1993_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ( ( Fin ( 18 + 1 ) ) → ℤ ) ) , ∀ ( y : ( ( Fin ( 92 + 1 ) ) → ℤ ) ) , ∀ ( _ : ( ∀ i : ( Fin ( 18 + 1 ) ) , ( ( 0 < ( x i ) ) ∧ ( ( x i ) ≤ 93 ) ) ) ) , ∀ ( _ : ( ∀ j : ( Fin ( 92 + 1 ) ) , ( ( 0 < ( y j ) ) ∧ ( ( y j ) ≤ 19 ) ) ) ) , ( ∃ I : ( Finset ( Fin ( 18 + 1 ) ) ) , ∃ J : ( Finset ( Fin ( 92 + 1 ) ) ) , ( ( I ≠ ∅ ) ∧ ( ( ∑ ( i : ↥ I ) , ( x i ) ) = ( ∑ ( j : ↥ J ) , ( y j ) ) ) ) )
```

### `putnam_1993_a5` · `PutnamBench.putnam_1993_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ¬ ( _root_.Irrational ( ( ( Calculus.integralOver ( Set.Ioo ( ( - 100 ) : ℝ ) ( - 10 ) ) ( fun x => ( ( ( ( x ^ 2 ) - x ) / ( ( ( x ^ 3 ) - ( 3 * x ) ) + 1 ) ) ^ 2 ) ) ) + ( Calculus.integralOver ( Set.Ioo ( ( 1 / 101 ) : ℝ ) ( 1 / 11 ) ) ( fun x => ( ( ( ( x ^ 2 ) - x ) / ( ( ( x ^ 3 ) - ( 3 * x ) ) + 1 ) ) ^ 2 ) ) ) ) + ( Calculus.integralOver ( Set.Ioo ( ( 101 / 100 ) : ℝ ) ( 11 / 10 ) ) ( fun x => ( ( ( ( x ^ 2 ) - x ) / ( ( ( x ^ 3 ) - ( 3 * x ) ) + 1 ) ) ^ 2 ) ) ) ) ) )
```

### `putnam_1993_a6` · `PutnamBench.putnam_1993_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( seq : ( ℕ → ℤ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( ( seq n ) = 2 ) ∨ ( ( seq n ) = 3 ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( ( seq n ) = 2 ) ↔ ( ∃ N : ℕ , ( n = ( ∑ ( i : Fin N ) , ( ( seq i ) + 1 ) ) ) ) ) ) ) , depends_only% [ seq ] ( ∃ r : ℝ , ∀ ( n : ℕ ) , ( ( seq n ) = 2 ) ↔ ( ( ∃ m : ℤ , ( ( n + 1 ) = ( 1 + ( Int.floor ( r * m ) ) ) ) ) ) )
```

### `putnam_1994_a1` · `PutnamBench.putnam_1994_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 1 ≤ n → ( ( 0 < ( a n ) ) ∧ ( ( a n ) ≤ ( ( a ( 2 * n ) ) + ( a ( ( 2 * n ) + 1 ) ) ) ) ) ) ) , ( Filter.Tendsto ( fun ( N : ℕ ) => ( ( ∑ ( n : ↥ ( Set.Icc 1 N ) ) , ( a n ) ) : ℝ ) ) Filter.atTop Filter.atTop )
```

### `putnam_1994_a3` · `PutnamBench.putnam_1994_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( T : ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ∀ ( _ : @Eq ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) T ( ( convexHull ℝ { ( !₂[ 0 , 0 ] ) , ( !₂[ 1 , 0 ] ) , ( !₂[ 0 , 1 ] ) } ) ) ) , ∀ ( color : ( T → ( Fin ( 3 + 1 ) ) ) ) , ( ∃ p q : ( ↥ T ) , ( ( ( color p ) = ( color q ) ) ∧ ( ( Dist.dist p q ) ≥ ( 2 - ( Real.sqrt 2 ) ) ) ) )
```

### `putnam_1994_a4` · `PutnamBench.putnam_1994_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A B : ( Matrix ( Fin 2 ) ( Fin 2 ) ℤ ) ) , ∀ ( _ : ( ( Nonempty ( Invertible A ) ) ∧ ( ( Nonempty ( Invertible ( A + B ) ) ) ∧ ( ( Nonempty ( Invertible ( A + ( 2 * B ) ) ) ) ∧ ( ( Nonempty ( Invertible ( A + ( 3 * B ) ) ) ) ∧ ( Nonempty ( Invertible ( A + ( 4 * B ) ) ) ) ) ) ) ) ) , ( Nonempty ( Invertible ( A + ( 5 * B ) ) ) )
```

### `putnam_1994_a5` · `PutnamBench.putnam_1994_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( r : ( ℕ → ℝ ) ) , ∀ ( S : ( Set ℝ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( r n ) > 0 ) ) ) , ∀ ( _ : ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( r m ) : ℝ ) ) Filter.atTop ( nhds 0 ) ) ) , ∀ ( _ : ( S = { x : ℝ | ( ∃ i : ( ( Fin ( 1993 + 1 ) ) → ℕ ) , ( ( ∀ ( j k : ( Fin ( 1993 + 1 ) ) ) , ( ∀ ( _ : ( j < k ) ) , ( ( i j ) < ( i k ) ) ) ) ∧ ( x = ( ∑ ( j : Fin 1994 ) , ( r ( i j ) ) ) ) ) ) } ) ) , ∀ ( a b : ℝ ) , ∀ ( _ : ( a < b ) ) , ( ∃ c d : ℝ , ( ( a ≤ c ) ∧ ( c < d ) ∧ ( ( d ≤ b ) ∧ ( ( ( Set.Ioo c d ) ∩ S ) = ∅ ) ) ) )
```

### `putnam_1995_a1` · `PutnamBench.putnam_1995_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Set ℝ ) ) , ∀ ( _ : ( ∀ a ∈ S , ∀ b ∈ S , ( ( a * b ) ∈ S ) ) ) , ∀ ( T U : ( Set ℝ ) ) , ∀ ( _ : ( ( T ⊆ S ) ∧ ( U ⊆ S ) ) ) , ∀ ( _ : ( ( T ∪ U ) = S ) ) , ∀ ( _ : ( ( T ∩ U ) = ∅ ) ) , ∀ ( _ : ( ∀ a ∈ T , ∀ b ∈ T , ∀ c ∈ T , ( ( ( a * b ) * c ) ∈ T ) ) ) , ∀ ( _ : ( ∀ a ∈ U , ∀ b ∈ U , ∀ c ∈ U , ( ( ( a * b ) * c ) ∈ U ) ) ) , ( ∀ a ∈ T , ∀ b ∈ T , ( ( a * b ) ∈ T ) ) ∨ ( ∀ a ∈ U , ∀ b ∈ U , ( ( a * b ) ∈ U ) )
```

### `putnam_1995_a2` · `PutnamBench.putnam_1995_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( convergent : ( ∀ ( _ : ( ℝ × ℝ ) ) , Prop ) ) , ∀ ( _ : convergent = ( fun ( ( a , b ) : ( ℝ × ℝ ) ) => ( ∃ L : ℝ , ( Filter.Tendsto ( fun ( t : ℝ ) => ( ( Calculus.integralOver ( Set.Icc ( b : ℝ ) t ) ( fun x => ( ( Real.sqrt ( ( Real.sqrt ( x + a ) ) - ( Real.sqrt x ) ) ) - ( Real.sqrt ( ( Real.sqrt x ) - ( Real.sqrt ( x - b ) ) ) ) ) ) ) : ℝ ) ) Filter.atTop ( nhds L ) ) ) ) ) , ∀ ( ab : ( ℝ × ℝ ) ) , ∀ ( _ : ( ( ( Prod.fst ab ) > 0 ) ∧ ( ( Prod.snd ab ) > 0 ) ) ) , ( ( convergent ab ) ↔ ( ab ∈ PutnamBench.putnam_1995_a2_solution ) )
```

### `putnam_1995_a3` · `PutnamBench.putnam_1995_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( relation : ( ( ( Fin ( 8 + 1 ) ) → ℤ ) → ( ( Fin ( 8 + 1 ) ) → ℤ ) → Prop ) ) , ∀ ( N : ( ( ( Fin ( 8 + 1 ) ) → ℤ ) → ℤ ) ) , ∀ ( _ : @Eq ( ( ( Fin ( 8 + 1 ) ) → ℤ ) → ℤ ) N ( fun dig => ( ∑ ( i : Fin 9 ) , ( ( dig i ) * ( 10 ^ ( i : ℕ ) ) ) ) ) ) , ∀ ( _ : ( ∀ ( d e : ( ( Fin ( 8 + 1 ) ) → ℤ ) ) , ( ( relation d e ) ↔ ( ( ∀ i : ( Fin ( 8 + 1 ) ) , ( ( 10 > ( d i ) ) ∧ ( ( d i ) ≥ 0 ) ∧ ( ( 10 > ( e i ) ) ∧ ( ( e i ) ≥ 0 ) ) ) ) ∧ ( ∀ i : ( Fin ( 8 + 1 ) ) , ( 7 ∣ ( N ( fun j => ( if ir_h : ( j = i ) then ( e j ) else ( d j ) ) ) ) ) ) ) ) ) ) , ∀ ( d e f : ( ( Fin ( 8 + 1 ) ) → ℤ ) ) , ∀ ( _ : ( ( relation d e ) ∧ ( relation e f ) ) ) , ∀ ( i : ( Fin ( 8 + 1 ) ) ) , ( 7 ∣ ( ( d i ) - ( f i ) ) )
```

### `putnam_1995_a4` · `PutnamBench.putnam_1995_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( necklace : ( ( Fin n ) → ℤ ) ) , ∀ ( _ : ( ( ∑ ( i : Fin n ) , ( necklace i ) ) = ( n - 1 ) ) ) , depends_only% [ n , necklace ] ( ∃ cut : ( Fin n ) , ∀ ( k : ℕ ) , ( ( ∑ ( i : ↥ { j : ( Fin n ) | ( j ≤ k ) } ) , ( necklace ( Calculus.addMod ( cut : Fin n ) i ) ) ) ≤ k ) )
```

### `putnam_1995_a5` · `PutnamBench.putnam_1995_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
PutnamBench.putnam_1995_a5_solution ↔ ( ∀ ( n : ℕ ) , ∀ ( x : ( ( Fin n ) → ( ℝ → ℝ ) ) ) , ∀ ( a : ( ( Fin n ) → ( Fin n ) → ℝ ) ) , ∀ ( _ : ( 0 < n ) ) , ∀ ( _ : ( ∀ i : ( Fin n ) , ( Differentiable ℝ ( x i ) ) ) ) , ∀ ( _ : ( ∀ ( i j : ( Fin n ) ) , ( ( a i j ) > 0 ) ) ) , ∀ ( _ : ( ∀ t : ℝ , ( ∀ i : ( Fin n ) , ( ( ( deriv ( ( x i ) : ℝ → _ ) ) t ) = ( ∑ ( j : Fin n ) , ( ( a i j ) * ( x j t ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ i : ( Fin n ) , ( Filter.Tendsto ( fun ( t : ℝ ) => ( ( x i t ) : ℝ ) ) Filter.atTop ( nhds 0 ) ) ) ) , ( ¬ ( ( ∀ b : ( ( Fin n ) → ℝ ) , ( ∀ ( _ : ( ∀ t : ℝ , ( ( ∑ ( i : Fin n ) , ( ( b i ) * ( x i t ) ) ) = 0 ) ) ) , ( ∀ i : ( Fin n ) , ( ( b i ) = 0 ) ) ) ) ) ) )
```

### `putnam_1995_a6` · `PutnamBench.putnam_1995_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( SM : ( ( n : ℕ ) → ( Set ( Matrix ( Fin 3 ) ( Fin n ) ℤ ) ) ) ) , ∀ ( Srowsums : ( ( n : ℕ ) → ( ( Matrix ( Fin 3 ) ( Fin n ) ℤ ) → ( Set ℤ ) ) ) ) , ∀ ( sumsprog : ( ( Set ℤ ) → Prop ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( SM n ) = { M : ( Matrix ( Fin 3 ) ( Fin n ) ℤ ) | ( ∀ j : ( Fin n ) , ( { x : ℤ | ( ∃ i : ( Fin 3 ) , ( ( M i j ) = x ) ) } = { 1 , 2 , 3 } ) ) } ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ∀ M : ( Matrix ( Fin 3 ) ( Fin n ) ℤ ) , ( ( Srowsums n M ) = { x : ℤ | ( ∃ i : ( Fin 3 ) , ( ( ∑ ( j : Fin n ) , ( M i j ) ) = x ) ) } ) ) ) ) , ∀ ( _ : ( ∀ sums : ( Set ℤ ) , ( ( sumsprog sums ) ↔ ( ( ( Set.encard sums ) = 3 ) ∧ ( ∃ a b c : ℤ , ( ( { a , b , c } = sums ) ∧ ( ( b = ( a + 1 ) ) ∧ ( c = ( a + 2 ) ) ) ) ) ) ) ) ) , ( ∃ ( n : ℕ ) , n ≥ 1995 ∧ ( ( Set.encard { M : ( ↥ ( SM n ) ) | ( sumsprog ( Srowsums n M ) ) } ) ≥ ( 4 * ( Set.encard { M : ( ↥ ( SM n ) ) | ( ( Set.encard ( Srowsums n M ) ) = 1 ) } ) ) ) )
```

### `putnam_1996_a2` · `PutnamBench.putnam_1996_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( O1 O2 : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∀ ( C₁ C₂ : ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ∀ ( _ : ( C₁ = ( Metric.sphere O1 1 ) ) ) , ∀ ( _ : ( C₂ = ( Metric.sphere O2 3 ) ) ) , ∀ ( _ : ( ( Dist.dist O1 O2 ) = 10 ) ) , ( { M : ( EuclideanSpace ℝ ( Fin 2 ) ) | ( ∃ X Y : ( EuclideanSpace ℝ ( Fin 2 ) ) , ( ( X ∈ C₁ ) ∧ ( ( Y ∈ C₂ ) ∧ ( M = ( midpoint ℝ X Y ) ) ) ) ) } = ( PutnamBench.putnam_1996_a2_solution O1 O2 ) )
```

### `putnam_1996_a3` · `PutnamBench.putnam_1996_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∀ ( choices : ( ( Fin ( 19 + 1 ) ) → ( Set ( Fin ( 5 + 1 ) ) ) ) ) , ( ∃ students : ( Finset ( Fin ( 19 + 1 ) ) ) , ∃ courses : ( Finset ( Fin ( 5 + 1 ) ) ) , ( ( ( Finset.card students ) = 5 ) ) ∧ ( ( ( ( Finset.card courses ) = 2 ) ) ∧ ( ( ( ( SetLike.coe courses ) ⊆ ( ⋂ s ∈ students , ( choices s ) ) ) ∨ ( ( SetLike.coe courses ) ⊆ ( ⋂ s ∈ students , ( Compl.compl ( choices s ) ) ) ) ) ) ) ) ) ↔ PutnamBench.putnam_1996_a3_solution
```

### `putnam_1996_a4` · `PutnamBench.putnam_1996_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A : Type _ ) [ _root_.Finite A ] , ∀ ( S : ( Set ( A × ( A × A )) ) ) , ∀ ( _ : ( ∀ ( a b c : A ) , ( ∀ ( _ : ( ( a , b , c ) ∈ S ) ) , ( ( a ≠ b ) ∧ ( ( b ≠ c ) ∧ ( a ≠ c ) ) ) ) ) ) , ∀ ( _ : ( ∀ ( a b c : A ) , ( ∀ ( _ : ( List.Pairwise ( fun x => ( fun t => ( x ≠ t ) ) ) [ a , b , c ] ) ) , ( ( ( a , b , c ) ∈ S ) ↔ ( ( b , c , a ) ∈ S ) ) ) ) ) , ∀ ( _ : ( ∀ ( a b c : A ) , ( ∀ ( _ : ( List.Pairwise ( fun x => ( fun t => ( x ≠ t ) ) ) [ a , b , c ] ) ) , ( ( ( a , b , c ) ∈ S ) ↔ ( ( c , b , a ) ∉ S ) ) ) ) ) , ∀ ( _ : ( ∀ ( a b c d : A ) , ( ∀ ( _ : ( List.Pairwise ( fun x => ( fun t => ( x ≠ t ) ) ) [ a , b , c , d ] ) ) , ( ( ( ( a , b , c ) ∈ S ) ∧ ( ( c , d , a ) ∈ S ) ) ↔ ( ( ( b , c , d ) ∈ S ) ∧ ( ( d , a , b ) ∈ S ) ) ) ) ) ) , ( ∃ g : ( A → ℝ ) , ( ( Function.Injective g ) ) ∧ ( ∀ ( a b c : A ) , ∀ ( _ : ( ( ( g a ) < ( g b ) ) ∧ ( ( g b ) < ( g c ) ) ) ) , ( ( a , b , c ) ∈ S ) ) )
```

### `putnam_1996_a5` · `PutnamBench.putnam_1996_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ℕ ) , ∀ ( _ : ( _root_.Prime p ) ) , ∀ ( _ : ( p > 3 ) ) , ∀ ( k : ℕ ) , ∀ ( _ : @Eq ℕ k ( ( Nat.floor ( ( 2 * ( p : ℚ ) ) / 3 ) ) ) ) , ( ( p ^ 2 ) ∣ ( ∑ i ∈ Finset.Icc 1 k , ( Nat.choose p i ) ) )
```

### `putnam_1996_a6` · `PutnamBench.putnam_1996_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( c : ℝ ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( c > 0 ) ) , ( ( ( _root_.Continuous f ) ) ∧ ( ( ∀ x : ℝ , ( ( f x ) = ( f ( ( x ^ 2 ) + c ) ) ) ) ) ) ↔ ( f ∈ ( PutnamBench.putnam_1996_a6_solution c ) )
```

### `putnam_1997_a3` · `PutnamBench.putnam_1997_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( series1 series2 : ( ℝ → ℝ ) ) , ∀ ( _ : ( series1 = ( fun ( x : ℝ ) => ( ∑' ( n : ℕ ) , ( ( ( ( ( - 1 ) ^ n ) * ( x ^ ( ( 2 * n ) + 1 ) ) ) / ( ∏ ( i : ↥ ( Finset.range n ) ) , ( 2 * ( ( i : ℝ ) + 1 ) ) ) ) : ℝ ) ) ) ) ) , ∀ ( _ : ( series2 = ( fun ( x : ℝ ) => ( ∑' ( n : ℕ ) , ( ( ( x ^ ( 2 * n ) ) / ( ∏ ( i : ↥ ( Finset.range n ) ) , ( ( 2 * ( ( i : ℝ ) + 1 ) ) ^ 2 ) ) ) : ℝ ) ) ) ) ) , ( Filter.Tendsto ( fun ( t : ℝ ) => ( ( Calculus.integralOver ( Set.Icc ( 0 : ℝ ) t ) ( fun x => ( ( series1 x ) * ( series2 x ) ) ) ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_1997_a3_solution ) )
```

### `putnam_1997_a4` · `PutnamBench.putnam_1997_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( G : Type _ ) [ _root_.Group G ] , ∀ ( «φ» : ( G → G ) ) , ∀ ( _ : ( ∀ ( g1 g2 g3 h1 h2 h3 : G ) , ( ∀ ( _ : ( ( ( ( g1 * g2 ) * g3 ) = 1 ) ∧ ( ( ( h1 * h2 ) * h3 ) = 1 ) ) ) , ( ( ( ( «φ» g1 ) * ( «φ» g2 ) ) * ( «φ» g3 ) ) = ( ( ( «φ» h1 ) * ( «φ» h2 ) ) * ( «φ» h3 ) ) ) ) ) ) , depends_only% [ G , «φ» ] ( ∃ a : G , let «ψ» := ( fun g => ( a * ( «φ» g ) ) ) ; ∀ ( x y : G ) , ( ( «ψ» ( x * y ) ) = ( ( «ψ» x ) * ( «ψ» y ) ) ) )
```

### `putnam_1997_a5` · `PutnamBench.putnam_1997_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( N : ( ( n : PNat ) → ( Set ( ( Fin n ) → PNat ) ) ) ) , ∀ ( _ : ( N = ( fun ( n : PNat ) => { t : ( ( Fin n ) → PNat ) | ( ( ∑ ( i : Fin n ) , ( 1 / ( ( t i ) : ℝ ) ) ) = 1 ) } ) ) ) , ( ( _root_.Odd ( Set.ncard ( N 10 ) ) ) ↔ PutnamBench.putnam_1997_a5_solution )
```

### `putnam_1997_a6` · `PutnamBench.putnam_1997_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℤ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( x : ( ℝ → ℤ → ℝ ) ) , ∀ ( _ : ( ∀ c : ℝ , ( ( x c 0 ) = 0 ) ) ) , ∀ ( _ : ( ∀ c : ℝ , ( ( x c 1 ) = 1 ) ) ) , ∀ ( _ : ( ∀ c : ℝ , ( ∀ k : ℤ , ∀ ( _ : ( k ≥ 0 ) ) , ( ( x c ( k + 2 ) ) = ( ( ( c * ( x c ( k + 1 ) ) ) - ( ( n - k ) * ( x c k ) ) ) / ( k + 1 ) ) ) ) ) ) , ∀ ( S : _ ) , ∀ ( _ : S = { c : ℝ | ( ( x c ( n + 1 ) ) = 0 ) } ) , ∀ ( k : ( ↥ ( Calculus.numbersFrom 1 n ) ) ) , ( ( x ( SupSet.sSup S ) k ) = ( PutnamBench.putnam_1997_a6_solution n k ) )
```

### `putnam_1998_a2` · `PutnamBench.putnam_1998_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( quadrant : ( ( EuclideanSpace ℝ ( Fin 2 ) ) → Prop ) ) , ∀ ( isarc : ( ( EuclideanSpace ℝ ( Fin 2 ) ) → ( EuclideanSpace ℝ ( Fin 2 ) ) → Prop ) ) , ∀ ( _ : ( ∀ P : ( EuclideanSpace ℝ ( Fin 2 ) ) , ( ( quadrant P ) ↔ ( ( ( P 0 ) > 0 ) ∧ ( ( ( P 1 ) > 0 ) ∧ ( ( Dist.dist 0 P ) = 1 ) ) ) ) ) ) , ∀ ( _ : ( ∀ ( P Q : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ( ( isarc P Q ) ↔ ( ( quadrant P ) ∧ ( ( quadrant Q ) ∧ ( ( P 0 ) > ( Q 0 ) ) ) ) ) ) ) , ∀ ( arc : ( ( EuclideanSpace ℝ ( Fin 2 ) ) → ( EuclideanSpace ℝ ( Fin 2 ) ) → ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) ) , ∀ ( _ : @Eq ( ( EuclideanSpace ℝ ( Fin 2 ) ) → ( EuclideanSpace ℝ ( Fin 2 ) ) → ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) arc ( fun P Q => { R : ( EuclideanSpace ℝ ( Fin 2 ) ) | ( ( quadrant R ) ∧ ( ( ( P 0 ) > ( R 0 ) ) ∧ ( ( R 0 ) > ( Q 0 ) ) ) ) } ) ) , ∀ ( A B : ( ( EuclideanSpace ℝ ( Fin 2 ) ) → ( EuclideanSpace ℝ ( Fin 2 ) ) → ℝ ) ) , ∀ ( _ : ( A = ( fun ( P Q : ( EuclideanSpace ℝ ( Fin 2 ) ) ) => ( Calculus.area { S : ( EuclideanSpace ℝ ( Fin 2 ) ) | ( ∃ R ∈ ( arc P Q ) , ( ( ( R 0 ) = ( S 0 ) ) ∧ ( ( ( R 1 ) > ( S 1 ) ) ∧ ( ( S 1 ) > 0 ) ) ) ) } ) ) ) ) , ∀ ( _ : ( B = ( fun ( P Q : ( EuclideanSpace ℝ ( Fin 2 ) ) ) => ( Calculus.area { S : ( EuclideanSpace ℝ ( Fin 2 ) ) | ( ∃ R ∈ ( arc P Q ) , ( ( ( R 1 ) = ( S 1 ) ) ∧ ( ( ( R 0 ) > ( S 0 ) ) ∧ ( ( S 0 ) > 0 ) ) ) ) } ) ) ) ) , depends_only% [ quadrant , isarc , arc , A , B ] ( ∃ f : ( ℝ → ℝ ) , ∀ ( P Q : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∀ ( _ : ( isarc P Q ) ) , ( ( ( A P Q ) + ( B P Q ) ) = ( f ( InnerProductGeometry.angle P Q ) ) ) )
```

### `putnam_1998_a3` · `PutnamBench.putnam_1998_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ContDiff ℝ 3 f ) ) , ( ∃ a : ℝ , ( ( ( ( ( f a ) * ( ( deriv ( f : ℝ → _ ) ) a ) ) * ( ( iteratedDeriv 2 ( f : ℝ → _ ) ) a ) ) * ( ( iteratedDeriv 3 ( f : ℝ → _ ) ) a ) ) ≥ 0 ) )
```

### `putnam_1998_a4` · `PutnamBench.putnam_1998_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A : ( ℕ → ( List ℕ ) ) ) , ∀ ( _ : ( ( A 1 ) = [ 0 ] ) ) , ∀ ( _ : ( ( A 2 ) = [ 1 ] ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n > 0 ) ) , ( ( A ( n + 2 ) ) = ( ( A ( n + 1 ) ) ++ ( A n ) ) ) ) ) , ( { n : ℕ | ( ( 1 ≤ n ) ∧ ( 11 ∣ ( Nat.ofDigits 10 ( List.reverse ( A n ) ) ) ) ) } = PutnamBench.putnam_1998_a4_solution )
```

### `putnam_1998_a5` · `PutnamBench.putnam_1998_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k : ℕ ) , ∀ ( c : ( ( Fin k ) → ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ∀ ( r : ( ( Fin k ) → ℝ ) ) , ∀ ( _ : ( ∀ i : ( Fin k ) , ( ( r i ) > 0 ) ) ) , ∀ ( E : ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ∀ ( _ : ( E ⊆ ( ⋃ ( i : ( Fin k ) ) , ( Metric.ball ( c i ) ( r i ) ) ) ) ) , ( ∃ n : ℕ , ∃ t : ( ( Fin n ) → ( Fin k ) ) , ( ∀ ( i j : ( Fin n ) ) , ∀ ( _ : ( i ≠ j ) ) , ( ( ( Metric.ball ( c ( t i ) ) ( r ( t i ) ) ) ∩ ( Metric.ball ( c ( t j ) ) ( r ( t j ) ) ) ) = ∅ ) ) ∧ ( ( E ⊆ ( ⋃ ( i : ( Fin n ) ) , ( Metric.ball ( c ( t i ) ) ( 3 * ( r ( t i ) ) ) ) ) ) ) )
```

### `putnam_1998_a6` · `PutnamBench.putnam_1998_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A B C : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∀ ( _ : ( ∀ i : ( Fin 2 ) , ( ∃ a b c : ℤ , ( ( ( A i ) = a ) ∧ ( ( ( B i ) = b ) ∧ ( ( C i ) = c ) ) ) ) ) ) , ∀ ( _ : ( ( A ≠ B ) ∧ ( ( A ≠ C ) ∧ ( B ≠ C ) ) ) ) , ∀ ( _ : ( ( ( ( Dist.dist A B ) + ( Dist.dist B C ) ) ^ 2 ) < ( ( 8 * ( Calculus.area ( convexHull ℝ { A , B , C } ) ) ) + 1 ) ) ) , ∀ ( threesquare : ( ∀ ( P Q R : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , Prop ) ) , ∀ ( _ : threesquare = ( fun ( P Q R : ( EuclideanSpace ℝ ( Fin 2 ) ) ) => ( ( ( Dist.dist Q P ) = ( Dist.dist Q R ) ) ∧ ( ( Inner.inner ℝ ( P - Q ) ( R - Q ) ) = 0 ) ) ) ) , ( ( threesquare A B C ) ) ∨ ( ( ( threesquare B C A ) ∨ ( threesquare C A B ) ) )
```

### `putnam_1999_a1` · `PutnamBench.putnam_1999_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
PutnamBench.putnam_1999_a1_solution ↔ ( ( ∃ f g h : ( Polynomial ℝ ) , ∀ ( x : ℝ ) , ( ( ( ( abs ( f x ) ) - ( abs ( g x ) ) ) + ( h x ) ) = ( if ir_h : ( x < ( - 1 ) ) then ( - 1 ) else ( if ir_h : ( x ≤ 0 ) then ( ( 3 * x ) + 2 ) else ( ( ( - 2 ) * x ) + 2 ) ) ) ) ) )
```

### `putnam_1999_a2` · `PutnamBench.putnam_1999_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ( Polynomial ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( p x ) ≥ 0 ) ) ) , ( ∃ k : ℕ , ∃ f : ( ( Fin k ) → ( Polynomial ℝ ) ) , ( ( k > 0 ) ) ∧ ( ( ∀ x : ℝ , ( ( p x ) = ( ∑ ( j : Fin k ) , ( ( Polynomial.eval x ( f j ) ) ^ 2 ) ) ) ) ) )
```

### `putnam_1999_a3` · `PutnamBench.putnam_1999_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : @Eq ( ℝ → ℝ ) f ( fun x => ( 1 / ( ( 1 - ( 2 * x ) ) - ( x ^ 2 ) ) ) ) ) , ∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ᶠ ( x : ℝ ) in nhds 0 , ( Filter.Tendsto ( fun ( N : ℕ ) => ( ( ∑ n ∈ Finset.range N , ( ( a n ) * ( x ^ n ) ) ) : ℝ ) ) Filter.atTop ( nhds ( f x ) ) ) ) ) , ∀ ( n : ℕ ) , ( ∃ m : ℕ , ( ( ( ( a n ) ^ 2 ) + ( ( a ( n + 1 ) ) ^ 2 ) ) = ( a m ) ) )
```

### `putnam_1999_a4` · `PutnamBench.putnam_1999_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( Filter.Tendsto ( fun ( i : ℕ ) => ( ( ∑ m ∈ Finset.range i , ( ∑' ( n : ℕ ) , ( ( ( ( ( m + 1 ) ^ 2 ) * ( n + 1 ) ) / ( ( 3 ^ ( m + 1 ) ) * ( ( ( n + 1 ) * ( 3 ^ ( m + 1 ) ) ) + ( ( m + 1 ) * ( 3 ^ ( n + 1 ) ) ) ) ) ) : ℝ ) ) ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_1999_a4_solution ) )
```

### `putnam_1999_a5` · `PutnamBench.putnam_1999_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∃ C : ℝ , ∀ ( p : ( Polynomial ℝ ) ) , ∀ ( _ : ( ( Polynomial.degree p ) = 1999 ) ) , ( ( Norm.norm ( p 0 ) ) ≤ ( C * ( intervalIntegral ( fun ( x : ℝ ) => ( Norm.norm ( p x ) ) ) ( - 1 ) 1 MeasureTheory.volume ) ) ) )
```

### `putnam_1999_a6` · `PutnamBench.putnam_1999_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℤ → ℝ ) ) , ∀ ( _ : ( ( a 1 ) = 1 ) ) , ∀ ( _ : ( ( a 2 ) = 2 ) ) , ∀ ( _ : ( ( a 3 ) = 24 ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 4 ≤ n → ( ( a n ) = ( ( ( ( 6 * ( ( a ( n - 1 ) ) ^ 2 ) ) * ( a ( n - 3 ) ) ) - ( ( 8 * ( a ( n - 1 ) ) ) * ( ( a ( n - 2 ) ) ^ 2 ) ) ) / ( ( a ( n - 2 ) ) * ( a ( n - 3 ) ) ) ) ) ) ) , ∀ ( n : ℤ ) , ∀ ( _ : ( n ≥ 1 ) ) , ( ∃ k : ℤ , ( ( a n ) = ( k * n ) ) )
```

Grammar regression for Decade1990A: 5089/5089 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## Decade1990B

SHA-256 of the checked page: `28b4eb7d2e6c4a6c095b13f6eaa52d35ba68762f8576404d2a02960c91916ff5`
SHA-256 of the Lean files that declare its statements: `279e4c1c50447d31fa85b473c7ec3473cffa109ef078106844d12d0bb7c29300`

### `putnam_1990_b1` · `PutnamBench.putnam_1990_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( ∀ ( f : ( ℝ → ℝ ) ) , Prop ) ) , ∀ ( _ : ∀ ( f : ( ℝ → ℝ ) ) , ( ( P f ) ↔ ( ∀ x : ℝ , ( ( ( f x ) ^ 2 ) = ( ( intervalIntegral ( fun ( t : ℝ ) => ( ( ( f t ) ^ 2 ) + ( ( ( deriv ( f : ℝ → _ ) ) t ) ^ 2 ) ) ) 0 x MeasureTheory.volume ) + 1990 ) ) ) ) ) , ∀ ( f : ( ℝ → ℝ ) ) , ( ( ( ContDiff ℝ 1 f ) ∧ ( P f ) ) ) ↔ ( f ∈ PutnamBench.putnam_1990_b1_solution )
```

### `putnam_1990_b2` · `PutnamBench.putnam_1990_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x z : ℝ ) , ∀ ( P : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( abs x ) < 1 ) ) , ∀ ( _ : ( ( abs z ) > 1 ) ) , ∀ ( _ : ( ∀ ( j : ℕ ) , 1 ≤ j → ( ( P j ) = ( ( ∏ ( i : Fin j ) , ( 1 - ( z * ( x ^ ( i : ℕ ) ) ) ) ) / ( ∏ ( i : ↥ ( Calculus.numbersFrom 1 j ) ) , ( z - ( x ^ ( i : ℕ ) ) ) ) ) ) ) ) , ( ( 1 + ( ∑' ( j : ↥ ( Set.Ici ( 1 : ℕ ) ) ) , ( ( ( 1 + ( x ^ ( j : ℕ ) ) ) * ( P j ) ) : ℝ ) ) ) = 0 )
```

### `putnam_1990_b3` · `PutnamBench.putnam_1990_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Set ( Matrix ( Fin 2 ) ( Fin 2 ) ℕ ) ) ) , ∀ ( _ : ( ∀ A ∈ S , ( ∀ ( i j : ( Fin 2 ) ) , ( ( ∃ x : ℤ , ( ( A i j ) = ( x ^ 2 ) ) ) ∧ ( ( A i j ) ≤ 200 ) ) ) ) ) , ∀ ( _ : ( ( Set.encard S ) > 50387 ) ) , ( ∃ A : ( Matrix ( Fin 2 ) ( Fin 2 ) ℕ ) , ( ( A ∈ S ) ) ∧ ( ( ∃ B ∈ S , ( ( A ≠ B ) ∧ ( ( A * B ) = ( B * A ) ) ) ) ) )
```

### `putnam_1990_b4` · `PutnamBench.putnam_1990_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( G : Type _ ) [ Fintype G ] , ∀ [ _root_.Group G ] , ∀ ( n : ℕ ) , ∀ ( a b : G ) , ( ∀ ( _ : ( ( n = ( Fintype.card G ) ) ∧ ( ( G = ( ↥ ( Subgroup.closure { a , b } ) ) ) ∧ ( ( G ≠ ( ↥ ( Subgroup.closure ( { a } ) ) ) ) ∧ ( G ≠ ( ↥ ( Subgroup.closure ( { b } ) ) ) ) ) ) ) ) , ( ∃ k : ( ℕ → G ) , ( ( ∀ x : G , ( ( Set.encard { i : ( Fin ( 2 * n ) ) | ( ( k i ) = x ) } ) = 2 ) ) ) ∧ ( ∀ ( i : ( Fin ( 2 * n ) ) ) , ( ( ( k ( ( i + 1 ) % ( 2 * n ) ) ) = ( ( k i ) * a ) ) ∨ ( ( k ( ( i + 1 ) % ( 2 * n ) ) ) = ( ( k i ) * b ) ) ) ) ) ) ↔ PutnamBench.putnam_1990_b4_solution
```

### `putnam_1990_b5` · `PutnamBench.putnam_1990_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∃ a : ( ℕ → ℝ ) , ( ( ∀ i : ℕ , ( ( a i ) ≠ 0 ) ) ) ∧ ( ∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 1 ) ) , ( ( Finset.card ( Multiset.toFinset ( Polynomial.roots ( ∑ i ∈ Finset.Iic ( n : ℕ ) , ( ( a i ) • ( ( Polynomial.X : ( Polynomial ℝ ) ) ^ i ) ) ) ) ) ) = n ) ) ) ) ↔ PutnamBench.putnam_1990_b5_solution
```

### `putnam_1991_b1` · `PutnamBench.putnam_1991_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m S : ( ℤ → ℤ ) ) , ∀ ( A : ℤ ) , ∀ ( a : ( ℕ → ℤ ) ) , ∀ ( _ : ( ∀ n : ℤ , ∀ ( _ : ( 0 ≤ n ) ) , ( ( ( ( m n ) ^ 2 ) ≤ n ) ∧ ( ∀ m' : ℤ , ( ∀ ( _ : ( ( m' ^ 2 ) ≤ n ) ) , ( m' ≤ ( m n ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ n : ℤ , ∀ ( _ : ( 0 ≤ n ) ) , ( ( S n ) = ( n - ( ( m n ) ^ 2 ) ) ) ) ) , ∀ ( _ : ( ( ( a 0 ) = A ) ∧ ( ∀ k : ℕ , ( ( a ( k + 1 ) ) = ( ( a k ) + ( S ( a k ) ) ) ) ) ) ) , ∀ ( _ : ( A > 0 ) ) , ( depends_only% [ m , S , A , a ] ( ∃ K c : ℕ , ∀ ( k : ℕ ) , ∀ ( _ : ( k ≥ K ) ) , ( ( a k ) = c ) ) ) ↔ ( A ∈ PutnamBench.putnam_1991_b1_solution )
```

### `putnam_1991_b2` · `PutnamBench.putnam_1991_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f g : ( ℝ → ℝ ) ) , ∀ ( _ : ( ¬ ( ∃ c : ℝ , ( ( f = ( Function.const ℝ c ) ) ∨ ( g = ( Function.const ℝ c ) ) ) ) ) ) , ∀ ( _ : ( ( Differentiable ℝ f ) ∧ ( Differentiable ℝ g ) ) ) , ∀ ( _ : ( ∀ ( x y : ℝ ) , ( ( f ( x + y ) ) = ( ( ( f x ) * ( f y ) ) - ( ( g x ) * ( g y ) ) ) ) ) ) , ∀ ( _ : ( ∀ ( x y : ℝ ) , ( ( g ( x + y ) ) = ( ( ( f x ) * ( g y ) ) + ( ( g x ) * ( f y ) ) ) ) ) ) , ∀ ( _ : ( ( ( deriv ( f : ℝ → _ ) ) 0 ) = 0 ) ) , ∀ ( x : ℝ ) , ( ( ( ( f x ) ^ 2 ) + ( ( g x ) ^ 2 ) ) = 1 )
```

### `putnam_1991_b4` · `PutnamBench.putnam_1991_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ℕ ) , ∀ ( _ : ( _root_.Odd p ) ) , ∀ ( _ : ( _root_.Prime p ) ) , ( Nat.ModEq ( p ^ 2 ) ( ∑ ( j : Fin ( p + 1 ) ) , ( ( Nat.choose p j ) * ( Nat.choose ( p + j ) j ) ) ) ( ( 2 ^ p ) + 1 ) )
```

### `putnam_1991_b5` · `PutnamBench.putnam_1991_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ℕ ) , ∀ ( _ : ( _root_.Odd p ) ) , ∀ ( _ : ( _root_.Prime p ) ) , ( ( Set.encard ( { z : ( ZMod p ) | ( ∃ x : ( ZMod p ) , ( z = ( x ^ 2 ) ) ) } ∩ { z : ( ZMod p ) | ( ∃ y : ( ZMod p ) , ( z = ( ( y ^ 2 ) + 1 ) ) ) } ) ) = ( PutnamBench.putnam_1991_b5_solution p ) )
```

### `putnam_1991_b6` · `PutnamBench.putnam_1991_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ) ) , ( IsGreatest { c : ℝ | ( ∀ ( u : ℝ ) , ( ( 0 < ( abs u ) ) ∧ ( ( abs u ) ≤ c ) ) → ( ∀ ( x : ℝ ) , ( ( 0 < x ) ∧ ( x < 1 ) ) → ( ( ( a ^ x ) * ( b ^ ( 1 - x ) ) ) ≤ ( ( a * ( ( Real.sinh ( u * x ) ) / ( Real.sinh u ) ) ) + ( b * ( ( Real.sinh ( u * ( 1 - x ) ) ) / ( Real.sinh u ) ) ) ) ) ) ) } ( PutnamBench.putnam_1991_b6_solution a b ) )
```

### `putnam_1992_b1` · `PutnamBench.putnam_1992_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 2 ) ) , ∀ ( A : ( ( Finset ℝ ) → ( Set ℝ ) ) ) , ∀ ( _ : @Eq ( ( Finset ℝ ) → ( Set ℝ ) ) A ( fun S => { x : ℝ | ( ∃ a ∈ S , ∃ b ∈ S , ( ( a ≠ b ) ∧ ( ( ( a + b ) / 2 ) = x ) ) ) } ) ) , ( IsLeast { k : ℤ | ( ∃ S : ( Finset ℝ ) , ( ( ( Finset.card S ) = n ) ∧ ( k = ( Set.ncard ( A S ) ) ) ) ) } ( PutnamBench.putnam_1992_b1_solution n ) )
```

### `putnam_1992_b2` · `PutnamBench.putnam_1992_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( Q : ( ℕ → ( ℕ → ℕ ) ) ) , ∀ ( _ : @Eq ( ℕ → ( ℕ → ℕ ) ) Q ( fun n k => ( Polynomial.coeff ( ( ( ( 1 + Polynomial.X ) + ( Polynomial.X ^ 2 ) ) + ( Polynomial.X ^ 3 ) ) ^ n ) k ) ) ) , ∀ ( n k : ℕ ) , ( ( Q n k ) = ( ∑ j ∈ Finset.Iic ( k : ℕ ) , ( ( Nat.choose n j ) * ( if ir_h : ( ( 2 * j ) ≤ k ) then ( Nat.choose n ( IRStatement.natSub k ( 2 * j ) ) ) else 0 ) ) ) )
```

### `putnam_1992_b3` · `PutnamBench.putnam_1992_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ( ( Fin 2 ) → ℝ ) → ℕ → ℝ ) ) , ∀ ( _ : ( ∀ p : ( ( Fin 2 ) → ℝ ) , ( ( ( a p 0 ) = ( p 0 ) ) ∧ ( ∀ n : ℕ , ( ( a p ( n + 1 ) ) = ( ( ( ( a p n ) ^ 2 ) + ( ( p 1 ) ^ 2 ) ) / 2 ) ) ) ) ) ) , ( PutnamBench.putnam_1992_b3_solution = ( Calculus.area { p : ( ( Fin 2 ) → ℝ ) | ( ∃ L : ℝ , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( a p m ) : ℝ ) ) Filter.atTop ( nhds L ) ) ) } ) )
```

### `putnam_1992_b4` · `PutnamBench.putnam_1992_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( valid : ( ( Polynomial ℝ ) → Prop ) ) , ∀ ( pair : ( ( Polynomial ℝ ) → ( Polynomial ℝ ) → Prop ) ) , ∀ ( _ : ( ∀ p : ( Polynomial ℝ ) , ( ( valid p ) ↔ ( ( p ≠ 0 ) ∧ ( ( ( Polynomial.degree p ) < 1992 ) ∧ ( _root_.IsCoprime p ( ( Polynomial.X ^ 3 ) - Polynomial.X ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ ( p f : ( Polynomial ℝ ) ) , ( ( pair p f ) ↔ ( ∃ g : ( Polynomial ℝ ) , ( ( iteratedDeriv 1992 ( ( fun x => ( ( p x ) / ( ( x ^ 3 ) - x ) ) ) : ℝ → _ ) ) = ( fun x => ( ( f x ) / ( g x ) ) ) ) ) ) ) ) , ( IsLeast { k : ℕ | ( ∃ p f : ( Polynomial ℝ ) , ( ( valid p ) ∧ ( ( pair p f ) ∧ ( k = ( Polynomial.degree f ) ) ) ) ) } PutnamBench.putnam_1992_b4_solution )
```

### `putnam_1992_b5` · `PutnamBench.putnam_1992_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( D : ( ℕ → ℚ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( D n ) = ( Matrix.det ( fun ( i : ( Fin ( IRStatement.natSub n 1 ) ) ) => ( fun ( j : ( Fin ( IRStatement.natSub n 1 ) ) ) => ( if ir_h : ( i = j ) then ( ( i : ℚ ) + 3 ) else 1 ) ) ) ) ) ) ) , ( PutnamBench.putnam_1992_b5_solution ↔ ( Bornology.IsBounded { x : ℚ | ( ∃ ( n : ℕ ) , n ≥ 2 ∧ ( ( ( D n ) / ( Nat.factorial n ) ) = x ) ) } ) )
```

### `putnam_1992_b6` · `PutnamBench.putnam_1992_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ∀ ( M : ( Set ( Matrix ( Fin n ) ( Fin n ) ℝ ) ) ) , ∀ ( _ : ( 1 ∈ M ) ) , ∀ ( _ : ( ∀ A ∈ M , ∀ B ∈ M , ( Xor' ( ( A * B ) ∈ M ) ( ( ( - A ) * B ) ∈ M ) ) ) ) , ∀ ( _ : ( ∀ A ∈ M , ∀ B ∈ M , ( ( ( A * B ) = ( B * A ) ) ∨ ( ( A * B ) = ( ( - B ) * A ) ) ) ) ) , ∀ ( _ : ( ∀ A ∈ M , ( ∀ ( _ : ( A ≠ 1 ) ) , ( ∃ B ∈ M , ( ( A * B ) = ( ( - B ) * A ) ) ) ) ) ) , ( ( Set.encard M ) ≤ ( n ^ 2 ) )
```

### `putnam_1993_b1` · `PutnamBench.putnam_1993_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { n : ℕ | ( ( 0 < n ) ∧ ( ∀ ( m : ℤ ) , ( ( 0 < m ) ∧ ( m < 1993 ) ) → ( ∃ k : ℤ , ( ( ( ( m / 1993 ) : ℝ ) < ( ( k / n ) : ℝ ) ) ∧ ( ( ( k / n ) : ℝ ) < ( ( ( m + 1 ) / 1994 ) : ℝ ) ) ) ) ) ) } PutnamBench.putnam_1993_b1_solution )
```

### `putnam_1993_b3` · `PutnamBench.putnam_1993_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( match PutnamBench.putnam_1993_b3_solution with | ( r , s ) => ( ( Calculus.area { p : ( ( Fin 2 ) → ℝ ) | ( ( 0 < p ) ∧ ( p < 1 ) ∧ ( _root_.Even ( _root_.round ( ( p 0 ) / ( p 1 ) ) ) ) ) } ) = ( r + ( s * Real.pi ) ) ) )
```

### `putnam_1993_b4` · `PutnamBench.putnam_1993_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( K : ( ( ℝ × ℝ ) → ℝ ) ) , ∀ ( f g : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ ( x y : ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) , ( ( K ( x , y ) ) > 0 ) ) ) , ∀ ( _ : ( _root_.ContinuousOn K { ( x , y ) : ( ℝ × ℝ ) | ( ( x ∈ ( Set.Icc ( 0 : ℝ ) 1 ) ) ∧ ( y ∈ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) } ) ) , ∀ ( _ : ( ∀ x : ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) , ( ( ( f x ) > 0 ) ∧ ( ( g x ) > 0 ) ) ) ) , ∀ ( _ : ( ( _root_.ContinuousOn f ( Set.Icc ( 0 : ℝ ) 1 ) ) ∧ ( _root_.ContinuousOn g ( Set.Icc ( 0 : ℝ ) 1 ) ) ) ) , ∀ ( _ : ( ∀ x : ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) , ( ( ( Calculus.integralOver ( Set.Ioo ( 0 : ℝ ) 1 ) ( fun y => ( ( f y ) * ( K ( x , y ) ) ) ) ) = ( g x ) ) ∧ ( ( Calculus.integralOver ( Set.Ioo ( 0 : ℝ ) 1 ) ( fun y => ( ( g y ) * ( K ( x , y ) ) ) ) ) = ( f x ) ) ) ) ) , ∀ ( x : ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) , ( ( f x ) = ( g x ) )
```

### `putnam_1993_b5` · `PutnamBench.putnam_1993_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ¬ ( ∃ p : ( ( Fin ( 3 + 1 ) ) → ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ( ∀ ( i j : ( Fin ( 3 + 1 ) ) ) , ( ∀ ( _ : ( i ≠ j ) ) , ( ∃ n : ℤ , ( ( ( Dist.dist ( p i ) ( p j ) ) = n ) ∧ ( _root_.Odd n ) ) ) ) ) ) )
```

### `putnam_1994_b1` · `PutnamBench.putnam_1994_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℤ ) , ( n ∈ PutnamBench.putnam_1994_b1_solution ) ↔ ( ( ( 0 < n ) ∧ ( ( Set.encard { m : ℕ | ( ( abs ( n - ( m ^ 2 ) ) ) ≤ 250 ) } ) = 15 ) ) )
```

### `putnam_1994_b2` · `PutnamBench.putnam_1994_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( c : ℝ ) , ( ( ∃ m b : ℝ , ( ( Set.encard { x : ℝ | ( ( ( m * x ) + b ) = ( ( ( ( ( x ^ 4 ) + ( 9 * ( x ^ 3 ) ) ) + ( c * ( x ^ 2 ) ) ) + ( 9 * x ) ) + 4 ) ) } ) = 4 ) ) ) ↔ ( c ∈ PutnamBench.putnam_1994_b2_solution )
```

### `putnam_1994_b3` · `PutnamBench.putnam_1994_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { k : ℝ | ( ∀ f : ( ℝ → ℝ ) , ( ∀ ( _ : ( ( ∀ x : ℝ , ( ( 0 < ( f x ) ) ∧ ( ( f x ) < ( ( deriv ( f : ℝ → _ ) ) x ) ) ) ) ∧ ( Differentiable ℝ f ) ) ) , ( ∃ N : ℝ , ( ∀ x : ℝ , ∀ ( _ : ( x > N ) ) , ( ( Real.exp ( k * x ) ) < ( f x ) ) ) ) ) ) } = PutnamBench.putnam_1994_b3_solution )
```

### `putnam_1994_b4` · `PutnamBench.putnam_1994_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( matgcd : ( ( Matrix ( Fin 2 ) ( Fin 2 ) ℤ ) → ℤ ) ) , ∀ ( A : ( Matrix ( Fin 2 ) ( Fin 2 ) ℤ ) ) , ∀ ( d : ( ℕ → ℤ ) ) , ∀ ( _ : ( ∀ M : ( Matrix ( Fin 2 ) ( Fin 2 ) ℤ ) , ( ( matgcd M ) = ( Int.gcd ( Int.gcd ( Int.gcd ( M 0 0 ) ( M 0 1 ) ) ( M 1 0 ) ) ( M 1 1 ) ) ) ) ) , ∀ ( _ : ( ( ( A 0 0 ) = 3 ) ∧ ( ( ( A 0 1 ) = 2 ) ∧ ( ( ( A 1 0 ) = 4 ) ∧ ( ( A 1 1 ) = 3 ) ) ) ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 1 ≤ n → ( ( d n ) = ( matgcd ( ( A ^ n ) - 1 ) ) ) ) ) , ( Filter.Tendsto ( fun ( m : ℕ ) => ( d m ) ) Filter.atTop Filter.atTop )
```

### `putnam_1994_b5` · `PutnamBench.putnam_1994_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( f : ( ℝ → ( ℤ → ℤ ) ) ) , ∀ ( _ : ( ∀ α : ℝ , ( ∀ x : ℤ , ( ( f α x ) = ( Int.floor ( α * x ) ) ) ) ) ) , depends_only% [ n , f ] ( ∃ α : ℝ , ∀ ( k : ℕ ) , ∀ ( _ : ( ( 1 ≤ k ) ∧ ( k ≤ n ) ) ) , ( ( ( Nat.iterate ( f α ) k ( n ^ 2 ) ) = ( ( n ^ 2 ) - k ) ) ∧ ( ( f ( α ^ k ) ( n ^ 2 ) ) = ( ( n ^ 2 ) - k ) ) ) )
```

### `putnam_1994_b6` · `PutnamBench.putnam_1994_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ( ℕ → ℤ ) ) , ∀ ( _ : ( ∀ a : ℕ , ( ( n a ) = ( ( 101 * a ) - ( 100 * ( 2 ^ a ) ) ) ) ) ) , ∀ ( a b c d : ( ↥ ( Calculus.numbersFrom 0 99 ) ) ) , ∀ ( _ : ( Int.ModEq 10100 ( ( n a ) + ( n b ) ) ( ( n c ) + ( n d ) ) ) ) , ( { a , b } = { c , d } )
```

### `putnam_1995_b1` · `PutnamBench.putnam_1995_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( Pi : ( ( _root_.Finpartition ( Finset.range ( 8 + 1 ) ) ) → ( ↥ ( Finset.range ( 8 + 1 ) ) ) → ℕ ) ) , ∀ ( _ : ( ∀ partition : ( _root_.Finpartition ( Finset.range ( 8 + 1 ) ) ) , ( ∀ k : ( ↥ ( Finset.range ( 8 + 1 ) ) ) , ( ( Pi partition k ) = ( Finset.card ( Exists.choose ( Finpartition.exists_mem partition ( Subtype.property k ) ) ) ) ) ) ) ) , ∀ ( Pt1 Pt2 : ( _root_.Finpartition ( Finset.range ( 8 + 1 ) ) ) ) , ( ∃ x : ( ↥ ( Finset.range ( 8 + 1 ) ) ) , ∃ y : ( ↥ ( Finset.range ( 8 + 1 ) ) ) , ( ( x ≠ y ) ∧ ( ( ( Pi Pt1 x ) = ( Pi Pt1 y ) ) ∧ ( ( Pi Pt2 x ) = ( Pi Pt2 y ) ) ) ) )
```

### `putnam_1995_b3` · `PutnamBench.putnam_1995_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( digits_set : _ ) , ∀ ( _ : digits_set = { f : ( ℕ → ℕ ) | ( ( ( f 0 ) ≠ 0 ) ∧ ( ( ∀ i : ( Fin ( n ^ 2 ) ) , ( ( f i ) ≤ 9 ) ) ∧ ( ∀ ( i : ℕ ) , ( n ^ 2 ) ≤ i → ( ( f i ) = 0 ) ) ) ) } ) , ∀ ( digits_to_matrix : ( ( ℕ → ℕ ) → ( Matrix ( Fin n ) ( Fin n ) ℤ ) ) ) , ∀ ( _ : @Eq ( ( ℕ → ℕ ) → ( Matrix ( Fin n ) ( Fin n ) ℤ ) ) digits_to_matrix ( fun f => ( fun ( i : ( Fin n ) ) => ( fun ( j : ( Fin n ) ) => ( f ( ( i * n ) + j ) ) ) ) ) ) , ( ( ∑' ( f : ↥ digits_set ) , ( Matrix.det ( digits_to_matrix f ) ) ) = ( PutnamBench.putnam_1995_b3_solution n ) )
```

### `putnam_1995_b4` · `PutnamBench.putnam_1995_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( contfrac : ℝ ) , ∀ ( _ : ( contfrac = ( 2207 - ( 1 / contfrac ) ) ) ) , ∀ ( _ : ( 1 < contfrac ) ) , ( match PutnamBench.putnam_1995_b4_solution with | ( a , b , c , d ) => ( ( contfrac ^ ( ( 1 : ℝ ) / 8 ) ) = ( ( a + ( b * ( Real.sqrt ( c : ℝ ) ) ) ) / d ) ) )
```

### `putnam_1995_b6` · `PutnamBench.putnam_1995_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( ℝ → ( Set ℕ ) ) ) , ∀ ( _ : @Eq ( ℝ → ( Set ℕ ) ) S ( fun α => { x : ℕ | ( ∃ ( n : ℕ ) , n ≥ 1 ∧ ( x = ( Nat.floor ( n * α ) ) ) ) } ) ) , ( ¬ ( ∃ ( α β γ : ℝ ) , ( ( α > 0 ) ∧ ( β > 0 ) ∧ ( γ > 0 ) ∧ ( ( ( ( S α ) ∩ ( S β ) ) = ∅ ) ∧ ( ( ( ( S β ) ∩ ( S γ ) ) = ∅ ) ∧ ( ( ( ( S α ) ∩ ( S γ ) ) = ∅ ) ∧ ( { m : ℕ | ( m ≥ 1 ) } = ( ( ( S α ) ∪ ( S β ) ) ∪ ( S γ ) ) ) ) ) ) ) ) )
```

### `putnam_1996_b1` · `PutnamBench.putnam_1996_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( selfish : ( ( Finset ℕ ) → Prop ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( ∀ s : ( Finset ℕ ) , ( ( ( selfish s ) ) = ( ( ( Finset.card s ) ∈ s ) ) ) ) ) , ∀ ( _ : ( n ≥ 1 ) ) , ( ( Set.encard { s : ( Finset ℕ ) | ( ( ( SetLike.coe s ) ⊆ ( Calculus.numbersFrom 1 n ) ) ∧ ( ( selfish s ) ∧ ( ∀ ss : ( Finset ℕ ) , ( ∀ ( _ : ( ss ⊂ s ) ) , ( ¬ ( selfish ss ) ) ) ) ) ) } ) = ( PutnamBench.putnam_1996_b1_solution n ) )
```

### `putnam_1996_b2` · `PutnamBench.putnam_1996_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( prododd : ℝ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( _ : ( prododd = ( ∏ i ∈ Finset.range ( 2 * n ) , ( if ir_h : ( _root_.Odd i ) then i else 1 ) ) ) ) , ( ( ( ( ( ( 2 * n ) - 1 ) / ( Real.exp 1 ) ) ^ ( ( ( 2 * ( n : ℝ ) ) - 1 ) / 2 ) ) < prododd ) ∧ ( prododd < ( ( ( ( 2 * n ) + 1 ) / ( Real.exp 1 ) ) ^ ( ( ( 2 * ( n : ℝ ) ) + 1 ) / 2 ) ) ) )
```

### `putnam_1996_b3` · `PutnamBench.putnam_1996_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 2 ) ) , ( IsGreatest { k : ℤ | ( ∃ x : ( ℕ → ℤ ) , ( ( ( Set.image x ( SetLike.coe ( Finset.range n ) ) ) = ( Calculus.numbersFrom 1 ( n : ℤ ) ) ) ∧ ( ( ∑ ( i : Fin n ) , ( ( x i ) * ( x ( ( i + 1 ) % n ) ) ) ) = k ) ) ) } ( PutnamBench.putnam_1996_b3_solution n ) )
```

### `putnam_1996_b4` · `PutnamBench.putnam_1996_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( matsin : ( ( Matrix ( Fin 2 ) ( Fin 2 ) ℝ ) → ( Matrix ( Fin 2 ) ( Fin 2 ) ℝ ) ) ) , ∀ ( mat1996 : ( Matrix ( Fin 2 ) ( Fin 2 ) ℝ ) ) , ∀ ( _ : ( ∀ A : ( Matrix ( Fin 2 ) ( Fin 2 ) ℝ ) , ( ( matsin A ) = ( _root_.tsum ( fun n => ( ( ( ( - 1 ) ^ n ) / ( ( Nat.factorial ( ( 2 * n ) + 1 ) ) : ℝ ) ) • ( A ^ ( ( 2 * n ) + 1 ) ) ) ) ( SummationFilter.unconditional ℕ ) ) ) ) ) , ∀ ( _ : ( ( ( mat1996 0 0 ) = 1 ) ∧ ( ( ( mat1996 0 1 ) = 1996 ) ∧ ( ( ( mat1996 1 0 ) = 0 ) ∧ ( ( mat1996 1 1 ) = 1 ) ) ) ) ) , ( ( ∃ A : ( Matrix ( Fin 2 ) ( Fin 2 ) ℝ ) , ( ( matsin A ) = mat1996 ) ) ) ↔ PutnamBench.putnam_1996_b4_solution
```

### `putnam_1996_b5` · `PutnamBench.putnam_1996_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( Δ : ( ( ( Fin n ) → ( Units ℤ ) ) → ( Fin n ) → ( Fin n ) → ℤ ) ) , ∀ ( balanced : ( ( ( Fin n ) → ( Units ℤ ) ) → Prop ) ) , ∀ ( _ : ( ∀ S : ( ( Fin n ) → ( Units ℤ ) ) , ( ∀ ( a b : ( Fin n ) ) , ( ∀ ( _ : ( a ≤ b ) ) , ( ( Δ S a b ) = ( ∑ i ∈ Finset.Icc ( a : ( Fin n ) ) b , ( Units.val ( S i ) ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ S : ( ( Fin n ) → ( Units ℤ ) ) , ( ( balanced S ) ↔ ( ∀ ( a b : ( Fin n ) ) , ( ∀ ( _ : ( a ≤ b ) ) , ( ( abs ( Δ S a b ) ) ≤ 2 ) ) ) ) ) ) , ( ( Set.ncard { S : ( ( Fin n ) → ( Units ℤ ) ) | ( balanced S ) } ) = ( PutnamBench.putnam_1996_b5_solution n ) )
```

### `putnam_1997_b1` · `PutnamBench.putnam_1997_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( F : ( ℕ → ℝ ) ) , ∀ ( _ : @Eq ( ℕ → ℝ ) F ( fun n => ( ∑ m ∈ Finset.Icc 1 ( IRStatement.natSub ( 6 * n ) 1 ) , ( Min.min ( PutnamBench.dist_to_int ( m / ( 6 * n ) ) ) ( PutnamBench.dist_to_int ( m / ( 3 * n ) ) ) ) ) ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ( ( F n ) = ( PutnamBench.putnam_1997_b1_solution n ) )
```

### `putnam_1997_b2` · `PutnamBench.putnam_1997_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f g : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( g x ) ≥ 0 ) ) ) , ∀ ( _ : ( ContDiff ℝ 1 f ) ) , ∀ ( _ : ( Differentiable ℝ ( deriv ( f : ℝ → _ ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( ( f x ) + ( ( iteratedDeriv 2 ( f : ℝ → _ ) ) x ) ) = ( ( ( - x ) * ( g x ) ) * ( ( deriv ( f : ℝ → _ ) ) x ) ) ) ) ) , ( Bornology.IsBounded ( Set.range ( fun x => ( abs ( f x ) ) ) ) )
```

### `putnam_1997_b3` · `PutnamBench.putnam_1997_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ( ( n ∈ PutnamBench.putnam_1997_b3_solution ) ↔ ( ¬ ( 5 ∣ ( Rat.den ( ∑ m ∈ Finset.Icc 1 n , ( 1 / m ) ) ) ) ) )
```

### `putnam_1997_b4` · `PutnamBench.putnam_1997_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ( ℕ → ℤ ) ) ) , ∀ ( _ : ( ∀ ( m n : ℕ ) , ( ( a m n ) = ( Polynomial.coeff ( ( ( 1 + Polynomial.X ) + ( Polynomial.X ^ 2 ) ) ^ m ) n ) ) ) ) , ∀ ( k : ℕ ) , ( ( 0 ≤ ( ∑ i ∈ Finset.Iic ( ( Nat.floor ( ( 2 * ( k : ℚ ) ) / 3 ) ) : ℕ ) , ( ( ( - 1 ) ^ i ) * ( a ( IRStatement.natSub k i ) i ) ) ) ) ∧ ( ( ∑ i ∈ Finset.Iic ( ( Nat.floor ( ( 2 * ( k : ℚ ) ) / 3 ) ) : ℕ ) , ( ( ( - 1 ) ^ i ) * ( a ( IRStatement.natSub k i ) i ) ) ) ≤ 1 ) )
```

### `putnam_1997_b5` · `PutnamBench.putnam_1997_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 2 ) ) , ( Nat.ModEq n ( PutnamBench.tetration 2 n ) ( PutnamBench.tetration 2 ( IRStatement.natSub n 1 ) ) )
```

### `putnam_1998_b1` · `PutnamBench.putnam_1998_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( InfSet.sInf { r : ℝ | ( ∃ x : ℝ , ( ( x > 0 ) ∧ ( ( ( ( ( ( x + ( 1 / x ) ) ^ 6 ) - ( ( x ^ 6 ) + ( 1 / ( x ^ 6 ) ) ) ) - 2 ) / ( ( ( x + ( 1 / x ) ) ^ 3 ) + ( ( x ^ 3 ) + ( 1 / ( x ^ 3 ) ) ) ) ) = r ) ) ) } ) = PutnamBench.putnam_1998_b1_solution )
```

### `putnam_1998_b2` · `PutnamBench.putnam_1998_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℝ ) , ∀ ( b : ℝ ) , ∀ ( _ : ( ( 0 < b ) ∧ ( b < a ) ) ) , ( ( InfSet.sInf { d : ℝ | ( ∃ c x : ℝ , ( ( d = ( ( ( Real.sqrt ( ( ( a - c ) ^ 2 ) + ( ( b - 0 ) ^ 2 ) ) ) + ( Real.sqrt ( ( ( c - x ) ^ 2 ) + ( ( 0 - x ) ^ 2 ) ) ) ) + ( Real.sqrt ( ( ( a - x ) ^ 2 ) + ( ( b - x ) ^ 2 ) ) ) ) ) ∧ ( ( ( ( Real.sqrt ( ( ( a - c ) ^ 2 ) + ( ( b - 0 ) ^ 2 ) ) ) + ( Real.sqrt ( ( ( c - x ) ^ 2 ) + ( ( 0 - x ) ^ 2 ) ) ) ) > ( Real.sqrt ( ( ( a - x ) ^ 2 ) + ( ( b - x ) ^ 2 ) ) ) ) ∧ ( ( ( ( Real.sqrt ( ( ( a - c ) ^ 2 ) + ( ( b - 0 ) ^ 2 ) ) ) + ( Real.sqrt ( ( ( a - x ) ^ 2 ) + ( ( b - x ) ^ 2 ) ) ) ) > ( Real.sqrt ( ( ( c - x ) ^ 2 ) + ( ( 0 - x ) ^ 2 ) ) ) ) ∧ ( ( ( Real.sqrt ( ( ( c - x ) ^ 2 ) + ( ( 0 - x ) ^ 2 ) ) ) + ( Real.sqrt ( ( ( a - x ) ^ 2 ) + ( ( b - x ) ^ 2 ) ) ) ) > ( Real.sqrt ( ( ( a - c ) ^ 2 ) + ( ( b - 0 ) ^ 2 ) ) ) ) ) ) ) ) } ) = ( PutnamBench.putnam_1998_b2_solution a b ) )
```

### `putnam_1998_b4` · `PutnamBench.putnam_1998_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( quantity : ( ℕ → ( ℕ → ℤ ) ) ) , ∀ ( _ : @Eq ( ℕ → ( ℕ → ℤ ) ) quantity ( fun n m => ( ∑ i ∈ Finset.range ( m * n ) , ( ( - 1 ) ^ ( ( IRStatement.natDiv i m ) + ( IRStatement.natDiv i n ) ) ) ) ) ) , ∀ ( n m : ℕ ) , ∀ ( _ : ( ( n > 0 ) ∧ ( m > 0 ) ) ) , ( ( ( quantity n m ) = 0 ) ↔ ( ( n , m ) ∈ PutnamBench.putnam_1998_b4_solution ) )
```

### `putnam_1998_b5` · `PutnamBench.putnam_1998_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( N : ℕ ) , ∀ ( _ : @Eq ℕ N ( ( ∑ i ∈ Finset.range ( 1997 + 1 ) , ( 10 ^ i ) ) ) ) , ( PutnamBench.putnam_1998_b5_solution = ( ( Nat.floor ( ( 10 ^ 1000 ) * ( Real.sqrt N ) ) ) % 10 ) )
```

### `putnam_1998_b6` · `PutnamBench.putnam_1998_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c : ℤ ) , ( ∃ n : ℤ , ( ( n > 0 ) ) ∧ ( ( ¬ ( ∃ k : ℤ , ( k = ( Real.sqrt ( ( ( ( n ^ 3 ) + ( a * ( n ^ 2 ) ) ) + ( b * n ) ) + c ) ) ) ) ) ) )
```

### `putnam_1999_b2` · `PutnamBench.putnam_1999_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P Q : ( Polynomial ℂ ) ) , ∀ ( _ : ( ( Polynomial.natDegree Q ) = 2 ) ) , ∀ ( _ : ( ∀ x : ℂ , ( ( P x ) = ( ( Q x ) * ( Polynomial.eval x ( Nat.iterate Polynomial.derivative 2 P ) ) ) ) ) ) , ∀ ( _ : ( ∃ x1 x2 : ℂ , ( ( x1 ≠ x2 ) ∧ ( ( ( P x1 ) = 0 ) ∧ ( ( P x2 ) = 0 ) ) ) ) ) , ( ∃ f : ( ( Fin ( Polynomial.natDegree P ) ) → ℂ ) , ( ∀ ( i j : ( Fin ( Polynomial.natDegree P ) ) ) , ∀ ( _ : ( i ≠ j ) ) , ( ( f i ) ≠ ( f j ) ) ) ∧ ( ( ∀ i : ( Fin ( Polynomial.natDegree P ) ) , ( ( P ( f i ) ) = 0 ) ) ) )
```

### `putnam_1999_b3` · `PutnamBench.putnam_1999_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A : _ ) , ∀ ( _ : A = { xy : ( ℝ × ℝ ) | ( ( 0 ≤ ( Prod.fst xy ) ) ∧ ( ( Prod.fst xy ) < 1 ) ∧ ( ( 0 ≤ ( Prod.snd xy ) ) ∧ ( ( Prod.snd xy ) < 1 ) ) ) } ) , ∀ ( S : ( ℝ → ℝ → ℝ ) ) , ∀ ( _ : @Eq ( ℝ → ℝ → ℝ ) S ( fun x y => ( ∑' ( m : ℕ ) , ( ( ∑' ( n : ℕ ) , ( ( if ir_h : ( ( m > 0 ) ∧ ( n > 0 ) ∧ ( ( ( ( 1 / 2 ) : ℝ ) ≤ ( ( m / n ) : ℝ ) ) ∧ ( ( ( m / n ) : ℝ ) ≤ ( 2 : ℝ ) ) ) ) then ( ( x ^ m ) * ( y ^ n ) ) else 0 ) : ℝ ) ) : ℝ ) ) ) ) , ( Filter.Tendsto (Function.uncurry (fun xy₁ => (fun xy₂ => ( ( ( 1 - ( xy₁ * ( xy₂ ^ 2 ) ) ) * ( 1 - ( ( xy₁ ^ 2 ) * xy₂ ) ) ) * ( S xy₁ xy₂ ) ) ) ) ) ( _root_.nhdsWithin ( 1 , 1 ) A ) ( _root_.nhds PutnamBench.putnam_1999_b3_solution ) )
```

### `putnam_1999_b4` · `PutnamBench.putnam_1999_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ContDiff ℝ 3 f ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n ≤ 3 ) ) , ( ∀ x : ℝ , ( ( ( iteratedDeriv n ( f : ℝ → _ ) ) x ) > 0 ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( ( iteratedDeriv 3 ( f : ℝ → _ ) ) x ) ≤ ( f x ) ) ) ) , ∀ ( x : ℝ ) , ( ( ( deriv ( f : ℝ → _ ) ) x ) < ( 2 * ( f x ) ) )
```

### `putnam_1999_b5` · `PutnamBench.putnam_1999_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 3 ) ) , ∀ ( «θ» : ℝ ) , ∀ ( _ : @Eq ℝ «θ» ( ( ( 2 * Real.pi ) / n ) ) ) , ∀ ( A : ( Matrix ( Fin n ) ( Fin n ) ℝ ) ) , ∀ ( _ : ( A = ( fun ( j k : ( Fin n ) ) => ( Real.cos ( ( ( j + 1 ) * «θ» ) + ( ( k + 1 ) * «θ» ) ) ) ) ) ) , ( ( Matrix.det ( 1 + A ) ) = ( PutnamBench.putnam_1999_b5_solution n ) )
```

### `putnam_1999_b6` · `PutnamBench.putnam_1999_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ℤ ) ) , ∀ ( _ : ( ∀ s ∈ S , ( s > 1 ) ) ) , ∀ ( _ : ( ∀ n : ℤ , ( ∃ s ∈ S , ( ( ( Int.gcd s n ) = 1 ) ∨ ( ( Int.gcd s n ) = s ) ) ) ) ) , ( ∃ s : ℤ , ( ( s ∈ S ) ) ∧ ( ( ∃ t ∈ S , ( _root_.Prime ( Int.gcd s t ) ) ) ) )
```

Grammar regression for Decade1990B: 4991/4991 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## Decade2000A

SHA-256 of the checked page: `179681d5af462152155d0a5ca0840bb1c4446a002764d108551615b2ec2c3d82`
SHA-256 of the Lean files that declare its statements: `2f67d970bc1e57047ab9328f9e3f4ef4654d0f451d82983c9c0ebfc66e7d5c37`

### `putnam_2000_a1` · `PutnamBench.putnam_2000_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A : ℝ ) , ∀ ( _ : ( A > 0 ) ) , ( { S : ℝ | ( ∃ x : ( ℕ → ℝ ) , ( ( ∀ j : ℕ , ( ( x j ) > 0 ) ) ∧ ( ( ( ∑' ( j : ℕ ) , ( ( x j ) : ℝ ) ) = A ) ∧ ( ( ∑' ( j : ℕ ) , ( ( ( x j ) ^ 2 ) : ℝ ) ) = S ) ) ) ) } = ( PutnamBench.putnam_2000_a1_solution A ) )
```

### `putnam_2000_a2` · `PutnamBench.putnam_2000_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ( ∃ N : ℤ , ∃ i : ( ( Fin ( 5 + 1 ) ) → ℕ ) , ( ( N > n ) ∧ ( ( N = ( ( ( i 0 ) ^ 2 ) + ( ( i 1 ) ^ 2 ) ) ) ∧ ( ( ( N + 1 ) = ( ( ( i 2 ) ^ 2 ) + ( ( i 3 ) ^ 2 ) ) ) ∧ ( ( N + 2 ) = ( ( ( i 4 ) ^ 2 ) + ( ( i 5 ) ^ 2 ) ) ) ) ) ) )
```

### `putnam_2000_a4` · `PutnamBench.putnam_2000_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∃ y : ℝ , ( Filter.Tendsto ( fun ( B : ℝ ) => ( ( Calculus.integralOver ( Set.Ioo ( 0 : ℝ ) B ) ( fun x => ( ( Real.sin x ) * ( Real.sin ( x ^ 2 ) ) ) ) ) : ℝ ) ) Filter.atTop ( nhds y ) ) )
```

### `putnam_2000_a5` · `PutnamBench.putnam_2000_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( r : ℝ ) , ∀ ( z : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∀ ( p : ( ( Fin 3 ) → ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ∀ ( _ : ( r > 0 ) ) , ∀ ( _ : ( ∀ ( n m : ( Fin 3 ) ) , ( ∀ ( _ : ( n ≠ m ) ) , ( ( p n ) ≠ ( p m ) ) ) ) ) , ∀ ( _ : ( ∀ n : ( Fin 3 ) , ( ∀ i : ( Fin 2 ) , ( ( ( p n ) i ) = ( _root_.round ( ( p n ) i ) ) ) ) ) ) , ∀ ( _ : ( ∀ n : ( Fin 3 ) , ( ( p n ) ∈ ( Metric.sphere z r ) ) ) ) , ( ∃ n m : ( Fin 3 ) , ( ( n ≠ m ) ∧ ( ( Dist.dist ( p n ) ( p m ) ) ≥ ( r ^ ( ( 1 : ℝ ) / 3 ) ) ) ) )
```

### `putnam_2000_a6` · `PutnamBench.putnam_2000_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( Polynomial ℤ ) ) , ∀ ( a : ( ℕ → ℤ ) ) , ∀ ( _ : ( ( a 0 ) = 0 ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( a ( n + 1 ) ) = ( f ( a n ) ) ) ) ) , ∀ ( _ : ( ∃ m : ℕ , ( ( m > 0 ) ∧ ( ( a m ) = 0 ) ) ) ) , ( ( ( a 1 ) = 0 ) ∨ ( ( a 2 ) = 0 ) )
```

### `putnam_2001_a1` · `PutnamBench.putnam_2001_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : Type _ ) , ∀ ( «∗» : ( Mul S ) ) , ∀ ( _ : ( ∀ ( a b : S ) , ( ( Calculus.star ( Calculus.star a b ) a ) = b ) ) ) , ∀ ( a b : S ) , ( ( Calculus.star a ( Calculus.star b a ) ) = b )
```

### `putnam_2001_a3` · `PutnamBench.putnam_2001_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( ℤ → ( Polynomial ℤ ) ) ) , ∀ ( _ : @Eq ( ℤ → ( Polynomial ℤ ) ) P ( fun m => ( ( ( Calculus.HasVariable.x ^ 4 ) - ( ( ( 2 * m ) + 4 ) * ( Calculus.HasVariable.x ^ 2 ) ) ) + ( ( m - 2 ) ^ 2 ) ) ) ) , ( { m : ℤ | ( ∃ a b : ( Polynomial ℤ ) , ( ( ( P m ) = ( a * b ) ) ∧ ( ( ∃ n ∈ { k : ℕ | ( k ≥ 1 ) } , ( ( Polynomial.coeff a n ) ≠ 0 ) ) ∧ ( ∃ n ∈ { k : ℕ | ( k ≥ 1 ) } , ( ( Polynomial.coeff b n ) ≠ 0 ) ) ) ) ) } = PutnamBench.putnam_2001_a3_solution )
```

### `putnam_2001_a5` · `PutnamBench.putnam_2001_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ExistsUnique ( fun ( ( a , n ) : ( ℤ × ℕ ) ) => ( ( a > 0 ) ∧ ( ( n > 0 ) ∧ ( ( ( a ^ ( n + 1 ) ) - ( ( a + 1 ) ^ n ) ) = 2001 ) ) ) ) )
```

### `putnam_2002_a1` · `PutnamBench.putnam_2002_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k : ℕ ) , ∀ ( P : ( ℕ → ( Polynomial ℝ ) ) ) , ∀ ( _ : ( k > 0 ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ∀ x : ℝ , ( ( ( iteratedDeriv n ( ( fun x' => ( 1 / ( ( x' ^ k ) - 1 ) ) ) : ℝ → _ ) ) x ) = ( ( Polynomial.eval x ( P n ) ) / ( ( ( x ^ k ) - 1 ) ^ ( n + 1 ) ) ) ) ) ) ) , ∀ ( n : ℕ ) , ( ( Polynomial.eval 1 ( P n ) ) = ( PutnamBench.putnam_2002_a1_solution k n ) )
```

### `putnam_2002_a2` · `PutnamBench.putnam_2002_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( unit_sphere : ( Set ( EuclideanSpace ℝ ( Fin 3 ) ) ) ) , ∀ ( _ : @Eq ( Set ( EuclideanSpace ℝ ( Fin 3 ) ) ) unit_sphere ( ( Metric.sphere 0 1 ) ) ) , ∀ ( hemi : ( ( EuclideanSpace ℝ ( Fin 3 ) ) → ( Set ( EuclideanSpace ℝ ( Fin 3 ) ) ) ) ) , ∀ ( _ : @Eq ( ( EuclideanSpace ℝ ( Fin 3 ) ) → ( Set ( EuclideanSpace ℝ ( Fin 3 ) ) ) ) hemi ( fun V => { P : ( EuclideanSpace ℝ ( Fin 3 ) ) | ( ( Inner.inner ℝ P V ) ≥ 0 ) } ) ) , ∀ ( S : ( Set ( EuclideanSpace ℝ ( Fin 3 ) ) ) ) , ∀ ( _ : ( ( S ⊆ unit_sphere ) ∧ ( ( Set.encard S ) = 5 ) ) ) , ( ∃ V : ( EuclideanSpace ℝ ( Fin 3 ) ) , ( ( V ≠ 0 ) ∧ ( ( Set.encard ( S ∩ ( hemi V ) ) ) ≥ 4 ) ) )
```

### `putnam_2002_a3` · `PutnamBench.putnam_2002_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n «Tₙ» : ℤ ) , ∀ ( _ : ( n ≥ 2 ) ) , ∀ ( _ : ( «Tₙ» = ( Set.ncard { S : ( Set ℤ ) | ( ( S ⊆ ( Calculus.numbersFrom 1 n ) ) ∧ ( ( Nonempty ( ↥ S ) ) ∧ ( ∃ k : ℤ , ( ( k : ℝ ) = ( ( 1 / ( Set.ncard S ) ) * ( ∑' ( s : ↥ S ) , ( s : ℤ ) ) ) ) ) ) ) } ) ) ) , ( _root_.Even ( «Tₙ» - n ) )
```

### `putnam_2002_a5` · `PutnamBench.putnam_2002_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℚ ) ) , ∀ ( _ : ( ( ( a 0 ) = 1 ) ∧ ( ∀ n : ℕ , ( ( ( a ( ( 2 * n ) + 1 ) ) = ( a n ) ) ∧ ( ( a ( ( 2 * n ) + 2 ) ) = ( ( a n ) + ( a ( n + 1 ) ) ) ) ) ) ) ) , ∀ ( q : ℚ ) , ∀ ( _ : ( q > 0 ) ) , ( q ∈ { r : ℚ | ( ∃ n ∈ { m : ℕ | ( m ≥ 1 ) } , ( ( ( a ( IRStatement.natSub n 1 ) ) / ( a n ) ) = r ) ) } )
```

### `putnam_2002_a6` · `PutnamBench.putnam_2002_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℕ → ( ℕ → ℝ ) ) ) , ∀ ( _ : ( ∀ b : ℕ , ( ( ( f b 1 ) = 1 ) ∧ ( ( ( f b 2 ) = 2 ) ∧ ( ∀ n ∈ { k : ℕ | ( k ≥ 3 ) } , ( ( f b n ) = ( n * ( f b ( List.length ( Nat.digits b n ) ) ) ) ) ) ) ) ) ) , ( { b ∈ { k : ℕ | ( k ≥ 2 ) } | ( ∃ L : ℝ , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( ∑ n ∈ Finset.Icc 1 m , ( 1 / ( f b n ) ) ) : ℝ ) ) Filter.atTop ( nhds L ) ) ) } = PutnamBench.putnam_2002_a6_solution )
```

### `putnam_2003_a1` · `PutnamBench.putnam_2003_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ( ( Set.encard { a : ( ℕ → ℤ ) | ( ∃ k : ℕ , ( ( k > 0 ) ∧ ( ( ( ∑ ( i : Fin k ) , ( a i ) ) = n ) ∧ ( ( ∀ i : ( Fin k ) , ( ( a i ) > 0 ) ) ∧ ( ( ∀ i : ( Fin ( IRStatement.natSub k 1 ) ) , ( ( a i ) ≤ ( a ( i + 1 ) ) ) ) ∧ ( ( ( a ( IRStatement.natSub k 1 ) ) ≤ ( ( a 0 ) + 1 ) ) ∧ ( ∀ ( i : ℕ ) , k ≤ i → ( ( a i ) = 0 ) ) ) ) ) ) ) ) } ) = ( PutnamBench.putnam_2003_a1_solution n ) )
```

### `putnam_2003_a2` · `PutnamBench.putnam_2003_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ∀ ( a b : ( ( Fin n ) → ℝ ) ) , ∀ ( _ : ( ∀ i : ( Fin n ) , ( ( ( a i ) ≥ 0 ) ∧ ( ( b i ) ≥ 0 ) ) ) ) , ( ( ( ( ∏ ( i : Fin n ) , ( a i ) ) ^ ( 1 / ( n : ℝ ) ) ) + ( ( ∏ ( i : Fin n ) , ( b i ) ) ^ ( 1 / ( n : ℝ ) ) ) ) ≤ ( ( ∏ ( i : Fin n ) , ( ( a i ) + ( b i ) ) ) ^ ( 1 / ( n : ℝ ) ) ) )
```

### `putnam_2003_a3` · `PutnamBench.putnam_2003_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( abs ( ( ( ( ( ( Real.sin x ) + ( Real.cos x ) ) + ( Real.tan x ) ) + ( 1 / ( Real.tan x ) ) ) + ( 1 / ( Real.cos x ) ) ) + ( 1 / ( Real.sin x ) ) ) ) ) ) ) , ( _root_.IsLeast ( Set.range f ) PutnamBench.putnam_2003_a3_solution )
```

### `putnam_2003_a4` · `PutnamBench.putnam_2003_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b c A B C : ℝ ) , ∀ ( _ : ( ( a ≠ 0 ) ∧ ( A ≠ 0 ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( abs ( ( ( a * ( x ^ 2 ) ) + ( b * x ) ) + c ) ) ≤ ( abs ( ( ( A * ( x ^ 2 ) ) + ( B * x ) ) + C ) ) ) ) ) , ( ( abs ( ( b ^ 2 ) - ( ( 4 * a ) * c ) ) ) ≤ ( abs ( ( B ^ 2 ) - ( ( 4 * A ) * C ) ) ) )
```

### `putnam_2003_a5` · `PutnamBench.putnam_2003_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( dyckpath : ( ( m : ℕ ) → ( Set ( ( Fin ( 2 * m ) ) → ℤ ) ) ) ) , ∀ ( _ : ( dyckpath = ( fun ( m : ℕ ) => { p : ( ( Fin ( 2 * m ) ) → ℤ ) | ( ( Set.range p ⊆ { ( - 1 ) , 1 } ) ∧ ( ( ( ∑ ( k : Fin ( 2 * m ) ) , ( p k ) ) = 0 ) ∧ ( ∀ j : ( Fin ( 2 * m ) ) , ( ( ∑ ( k : Fin ( 2 * m ) ) , ( if ir_h : ( k ≤ j ) then ( p k ) else 0 ) ) ≥ 0 ) ) ) ) } ) ) ) , ∀ ( noevenreturn : ( ( m : ℕ ) → ( Set ( ( Fin ( 2 * m ) ) → ℤ ) ) ) ) , ∀ ( _ : ( noevenreturn = ( fun ( m : ℕ ) => { p : ( ( Fin ( 2 * m ) ) → ℤ ) | ( ¬ ( ∃ ( i j : ( Fin ( 2 * m ) ) ) , ( ( i < j ) ∧ ( ( ( p i ) = 1 ) ∧ ( ( ∀ k ∈ ( Set.Ioc i j ) , ( ( p k ) = ( - 1 ) ) ) ∧ ( ( _root_.Even ( IRStatement.natSub j i ) ) ∧ ( ( ∑ ( k : Fin ( 2 * m ) ) , ( if ir_h : ( k ≤ j ) then ( p k ) else 0 ) ) = 0 ) ) ) ) ) ) ) } ) ) ) , depends_only% [ n , dyckpath , noevenreturn ] ( ∃ f : ( ( ( Fin ( 2 * n ) ) → ℤ ) → ( ( Fin ( 2 * ( IRStatement.natSub n 1 ) ) ) → ℤ ) ) , ∀ y ∈ ( dyckpath ( IRStatement.natSub n 1 ) ) , ( ExistsUnique ( fun ( x : ( ( Fin ( 2 * n ) ) → ℤ ) ) => ( ( x ∈ ( ( dyckpath n ) ∩ ( noevenreturn n ) ) ) ∧ ( ( f x ) = y ) ) ) ) )
```

### `putnam_2003_a6` · `PutnamBench.putnam_2003_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( r : ( ( Set ℕ ) → ℕ → ℕ ) ) , ∀ ( _ : ( ∀ S : ( Set ℕ ) , ( ∀ n : ℕ , ( ( r S n ) = ( ∑' ( s1 : ↥ S ) , ( ∑' ( s2 : ↥ S ) , ( if ir_h : ( ( s1 ≠ s2 ) ∧ ( ( s1 + s2 ) = n ) ) then 1 else 0 ) ) ) ) ) ) ) , ( ( ∃ A B : ( Set ℕ ) , ( ( ( A ∪ B ) = ( Set.univ : Set ℕ ) ) ) ∧ ( ( ( ( A ∩ B ) = ∅ ) ) ∧ ( ( ∀ n : ℕ , ( ( r A n ) = ( r B n ) ) ) ) ) ) ) ↔ PutnamBench.putnam_2003_a6_solution
```

### `putnam_2004_a1` · `PutnamBench.putnam_2004_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( ( ℕ → ( Fin 2 ) ) → ℕ → ℝ ) ) , ∀ ( _ : ( ∀ attempts : ( ℕ → ( Fin 2 ) ) , ( ∀ ( N : ℕ ) , 1 ≤ N → ( ( S attempts N ) = ( ( ∑ ( i : Fin N ) , ( ( attempts i ) : ℕ ) ) / N ) ) ) ) ) , ( ∀ ( attempts : ( ℕ → ( Fin 2 ) ) ) , ∀ ( a b : ℕ ) , ∀ ( _ : ( ( 1 ≤ a ) ∧ ( a < b ) ∧ ( ( ( S attempts a ) < 0.8 ) ∧ ( 0.8 < ( S attempts b ) ) ) ) ) , ( ∃ c : ℕ , ( ( a < c ) ∧ ( c < b ) ∧ ( ( S attempts c ) = 0.8 ) ) ) ) ↔ PutnamBench.putnam_2004_a1_solution
```

### `putnam_2004_a3` · `PutnamBench.putnam_2004_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( u : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( ( u 0 ) = 1 ) ∧ ( ( ( u 1 ) = 1 ) ∧ ( ( u 2 ) = 1 ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( Matrix.det ( fun ( i : ( Fin 2 ) ) => ( fun ( j : ( Fin 2 ) ) => ( u ( ( n + ( i * 2 ) ) + j ) ) ) ) ) = ( Nat.factorial n ) ) ) ) , ∀ ( n : ℕ ) , ( ∃ m : ℤ , ( ( u n ) = m ) )
```

### `putnam_2004_a4` · `PutnamBench.putnam_2004_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( x : ( ( Fin n ) → ℝ ) ) , ∀ ( avals : ( ∀ ( N : ℕ ) ( a : ( ℕ → ( ( Fin n ) → ℝ ) ) ) , Prop ) ) , ∀ ( _ : ∀ ( N : ℕ ) ( a : ( ℕ → ( ( Fin n ) → ℝ ) ) ) , ( ( avals N a ) ↔ ( ∀ i : ( Fin N ) , ( ∀ j : ( Fin n ) , ( ( ( a i j ) = ( - 1 ) ) ∨ ( ( ( a i j ) = 0 ) ∨ ( ( a i j ) = 1 ) ) ) ) ) ) ) , ( ∃ N : ℕ , ∃ c : ( ( Fin N ) → ℚ ) , ∃ a : ( ℕ → ( ( Fin n ) → ℝ ) ) , ( ( avals N a ) ∧ ( ( ∏ ( i : Fin n ) , ( x i ) ) = ( ∑ ( i : Fin N ) , ( ( c i ) * ( ( ∑ ( j : Fin n ) , ( ( a i j ) * ( x j ) ) ) ^ n ) ) ) ) ) )
```

### `putnam_2004_a6` · `PutnamBench.putnam_2004_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ( ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) × ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) → ℝ ) ) , ∀ ( _ : ( _root_.Continuous f ) ) , ( ( ( Calculus.integralAll ( fun ( y : ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) => ( ( Calculus.integralAll ( fun ( x : ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) => ( f ( x , y ) ) ) ) ^ 2 ) ) ) + ( Calculus.integralAll ( fun ( x : ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) => ( ( Calculus.integralAll ( fun ( y : ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) => ( f ( x , y ) ) ) ) ^ 2 ) ) ) ) ≤ ( ( ( Calculus.integralAll ( fun ( y : ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) => ( Calculus.integralAll ( fun ( x : ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) => ( f ( x , y ) ) ) ) ) ) ^ 2 ) + ( Calculus.integralAll ( fun ( y : ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) => ( Calculus.integralAll ( fun ( x : ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) => ( ( f ( x , y ) ) ^ 2 ) ) ) ) ) ) )
```

### `putnam_2005_a1` · `PutnamBench.putnam_2005_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℤ ) , ∀ ( _ : ( n > 0 ) ) , ( ∃ k : ℕ , ∃ a : ( ( Fin k ) → ( Fin 2 ) → ℕ ) , ( ( n = ( ∑ ( i : Fin k ) , ( ( 2 ^ ( a i 0 ) ) * ( 3 ^ ( a i 1 ) ) ) ) ) ) ∧ ( ∀ ( i j : ( Fin k ) ) , ∀ ( _ : ( i ≠ j ) ) , ( ¬ ( ( ( 2 ^ ( a i 0 ) ) * ( 3 ^ ( a i 1 ) ) ) ∣ ( ( 2 ^ ( a j 0 ) ) * ( 3 ^ ( a j 1 ) ) ) ) ) ) )
```

### `putnam_2005_a2` · `PutnamBench.putnam_2005_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( S : ( Set ( ℤ × ℤ ) ) ) , ∀ ( unit : ( ( ℤ × ℤ ) → ( ℤ × ℤ ) → Prop ) ) , ∀ ( rooktour : ( ( ℕ → ( ℤ × ℤ ) ) → Prop ) ) , ∀ ( _ : ( S = ( Set.prod ( Calculus.numbersFrom 1 ( n : ℤ ) ) ( Set.Icc ( 1 : ℤ ) 3 ) ) ) ) , ∀ ( _ : ( unit = ( fun ( ( c , d ) : ( ℤ × ℤ ) ) ( ( c_1 , d_1 ) : ( ℤ × ℤ ) ) => ( ( ( c = c_1 ) ∧ ( ( abs ( d_1 - d ) ) = 1 ) ) ∨ ( ( d = d_1 ) ∧ ( ( abs ( c_1 - c ) ) = 1 ) ) ) ) ) ) , ∀ ( _ : ( rooktour = ( fun ( p : ( ℕ → ( ℤ × ℤ ) ) ) => ( ( ∀ P ∈ S , ( ExistsUnique ( fun ( i : ℕ ) => ( ( ( 1 ≤ i ) ∧ ( i ≤ ( 3 * n ) ) ) ∧ ( ( p i ) = P ) ) ) ) ) ∧ ( ( ∀ ( i : ℕ ) , ( ( 1 ≤ i ) ∧ ( i ≤ ( IRStatement.natSub ( 3 * n ) 1 ) ) ) → ( unit ( p i ) ( p ( i + 1 ) ) ) ) ∧ ( ( ( p 0 ) = 0 ) ∧ ( ∀ i : ℕ , ∀ ( _ : ( i > ( 3 * n ) ) ) , ( ( p i ) = 0 ) ) ) ) ) ) ) ) , ( ( Set.encard { p : ( ℕ → ( ℤ × ℤ ) ) | ( ( rooktour p ) ∧ ( ( ( p 1 ) = ( 1 , 1 ) ) ∧ ( ( p ( 3 * n ) ) = ( ( n : ℤ ) , 1 ) ) ) ) } ) = ( PutnamBench.putnam_2005_a2_solution n ) )
```

### `putnam_2005_a3` · `PutnamBench.putnam_2005_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ( Polynomial ℂ ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ∀ ( g : ( ℂ → ℂ ) ) , ∀ ( _ : ( ( Polynomial.degree p ) = n ) ) , ∀ ( _ : ( ∀ z : ℂ , ( ∀ ( _ : ( ( p z ) = 0 ) ) , ( ( Norm.norm z ) = 1 ) ) ) ) , ∀ ( _ : ( ∀ z : ℂ , ( ( g z ) = ( ( p z ) / ( z ^ ( ( n : ℂ ) / 2 ) ) ) ) ) ) , ∀ ( z : ℂ ) , ∀ ( _ : ( ( z ≠ 0 ) ∧ ( ( _root_.DifferentiableAt ℂ g z ) ∧ ( ( _root_.deriv g z ) = 0 ) ) ) ) , ( ( Norm.norm z ) = 1 )
```

### `putnam_2005_a4` · `PutnamBench.putnam_2005_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( H : ( Matrix ( Fin n ) ( Fin n ) ℝ ) ) , ∀ ( a b : ℕ ) , ∀ ( S : ( Matrix ( Fin a ) ( Fin b ) ℝ ) ) , ∀ ( _ : ( n ≥ 1 ) ) , ∀ ( _ : ( ∀ ( i j : ( Fin n ) ) , ( ( ( H i j ) = 1 ) ∨ ( ( H i j ) = ( - 1 ) ) ) ) ) , ∀ ( _ : ( Matrix.HasOrthogonalRows H ) ) , ∀ ( _ : ( ( 1 ≤ a ) ∧ ( a ≤ n ) ∧ ( ( 1 ≤ b ) ∧ ( b ≤ n ) ) ) ) , ∀ ( _ : ( ∃ rri : ( ( Fin a ) → ( Fin n ) ) , ∃ cri : ( ( Fin b ) → ( Fin n ) ) , ( ( Function.Injective rri ) ∧ ( ( Function.Injective cri ) ∧ ( S = ( Matrix.submatrix H rri cri ) ) ) ) ) ) , ∀ ( _ : ( ∀ i : ( Fin a ) , ( ∀ j : ( Fin b ) , ( ( S i j ) = 1 ) ) ) ) , ( ( a * b ) ≤ n )
```

### `putnam_2005_a5` · `PutnamBench.putnam_2005_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( intervalIntegral ( fun ( x : ℝ ) => ( ( Real.log ( x + 1 ) ) / ( ( x ^ 2 ) + 1 ) ) ) 0 1 MeasureTheory.volume ) = PutnamBench.putnam_2005_a5_solution )
```

### `putnam_2006_a1` · `PutnamBench.putnam_2006_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( Calculus.volumeOf { ( x , y , z ) : ( ℝ × ( ℝ × ℝ )) | ( ( ( ( ( ( x ^ 2 ) + ( y ^ 2 ) ) + ( z ^ 2 ) ) + 8 ) ^ 2 ) ≤ ( 36 * ( ( x ^ 2 ) + ( y ^ 2 ) ) ) ) } ) = PutnamBench.putnam_2006_a1_solution )
```

### `putnam_2006_a3` · `PutnamBench.putnam_2006_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ( ℤ → ℤ ) ) , ∀ ( _ : ( ∀ ( k : ℤ ) , ( ( 0 ≤ k ) ∧ ( k ≤ 2006 ) ) → ( ( x k ) = k ) ) ) , ∀ ( _ : ( ∀ k : ℤ , ∀ ( _ : ( k ≥ 2006 ) ) , ( ( x ( k + 1 ) ) = ( ( x k ) + ( x ( k - 2005 ) ) ) ) ) ) , ( ∃ i : ℕ , ( ( i > 0 ) ) ∧ ( ( ∀ j : ( ↥ ( Finset.range ( 2004 + 1 ) ) ) , ( 2006 ∣ ( x ( i + j ) ) ) ) ) )
```

### `putnam_2006_a4` · `PutnamBench.putnam_2006_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( pnat : ( ( Equiv.Perm ( Fin n ) ) → ℕ → ℕ ) ) , ∀ ( pcount : ( ( Equiv.Perm ( Fin n ) ) → ℕ ) ) , ∀ ( _ : ( n > 1 ) ) , ∀ ( _ : ( ∀ p : ( Equiv.Perm ( Fin n ) ) , ( ∀ k : ( Fin n ) , ( ( pnat p k ) = ( p k ) ) ) ) ) , ∀ ( _ : ( ∀ p : ( Equiv.Perm ( Fin n ) ) , ( ( pcount p ) = ( Set.encard { k : ( Fin n ) | ( ( ( ( k : ℕ ) = 0 ) ∨ ( ( pnat p ( IRStatement.natSub k 1 ) ) < ( pnat p k ) ) ) ∧ ( ( k = ( IRStatement.natSub n 1 ) ) ∨ ( ( pnat p k ) > ( pnat p ( k + 1 ) ) ) ) ) } ) ) ) ) , ( ( ( ∑ ( p : ( Equiv.Perm ( Fin n ) ) ) , ( pcount p ) ) / ( Set.ncard { p : ( Equiv.Perm ( Fin n ) ) | ( Bool.true = Bool.true ) } ) ) = ( PutnamBench.putnam_2006_a4_solution n ) )
```

### `putnam_2006_a5` · `PutnamBench.putnam_2006_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( «θ» : ℝ ) , ∀ ( a : ( ( ↥ ( Calculus.numbersFrom 1 n ) ) → ℝ ) ) , ∀ ( _ : ( _root_.Odd n ) ) , ∀ ( _ : ( _root_.Irrational ( «θ» / Real.pi ) ) ) , ∀ ( _ : ( ∀ k : ( ↥ ( Calculus.numbersFrom 1 n ) ) , ( ( a k ) = ( Real.tan ( «θ» + ( ( k * Real.pi ) / n ) ) ) ) ) ) , ( ( ( ∑ ( k : ↥ ( Set.Icc 1 n ) ) , ( a k ) ) / ( ∏ ( k : ↥ ( Set.Icc 1 n ) ) , ( a k ) ) ) = ( PutnamBench.putnam_2006_a5_solution n ) )
```

### `putnam_2007_a1` · `PutnamBench.putnam_2007_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( ∀ ( f : ( ℝ → ℝ ) ) , Prop ) ) , ∀ ( _ : ∀ ( f : ( ℝ → ℝ ) ) , ( ( P f ) ↔ ( ∃ x y : ℝ , ( ( ( f x ) = y ) ∧ ( ( ( f y ) = x ) ∧ ( ( ( ( deriv ( f : ℝ → _ ) ) x ) * ( ( deriv ( f : ℝ → _ ) ) y ) ) = 1 ) ) ) ) ) ) , ∀ ( α : ℝ ) , ( ( P ( fun t => ( ( ( α * ( t ^ 2 ) ) + ( α * t ) ) + ( 1 / 24 ) ) ) ) ↔ ( α ∈ PutnamBench.putnam_2007_a1_solution ) )
```

### `putnam_2007_a2` · `PutnamBench.putnam_2007_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { y : ENNReal | ( ∃ S : ( Set ( ( Fin 2 ) → ℝ ) ) , ( ( Convex ℝ S ) ∧ ( ( ∃ p ∈ S , ( ( ( p 0 ) > 0 ) ∧ ( ( ( p 1 ) > 0 ) ∧ ( ( ( p 0 ) * ( p 1 ) ) = 1 ) ) ) ) ∧ ( ( ∃ p ∈ S , ( ( ( p 0 ) < 0 ) ∧ ( ( ( p 1 ) < 0 ) ∧ ( ( ( p 0 ) * ( p 1 ) ) = 1 ) ) ) ) ∧ ( ( ∃ p ∈ S , ( ( ( p 0 ) < 0 ) ∧ ( ( ( p 1 ) > 0 ) ∧ ( ( ( p 0 ) * ( p 1 ) ) = ( - 1 ) ) ) ) ) ∧ ( ( ∃ p ∈ S , ( ( ( p 0 ) > 0 ) ∧ ( ( ( p 1 ) < 0 ) ∧ ( ( ( p 0 ) * ( p 1 ) ) = ( - 1 ) ) ) ) ) ∧ ( ( Calculus.vol S ) = y ) ) ) ) ) ) ) } PutnamBench.putnam_2007_a2_solution )
```

### `putnam_2007_a3` · `PutnamBench.putnam_2007_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k : ℕ ) , ∀ ( _ : ( k > 0 ) ) , ∀ ( perms : ( Set ( ( Fin ( ( 3 * k ) + 1 ) ) → ℤ ) ) ) , ∀ ( goodperms : _ ) , ∀ ( _ : goodperms = { f ∈ perms | ( ¬ ( ∃ j : ( Fin ( ( 3 * k ) + 1 ) ) , ( 3 ∣ ( ∑ ( i : Fin ( ( 3 * k ) + 1 ) ) , ( if ir_h : ( i ≤ j ) then ( f i ) else 0 ) ) ) ) ) } ) , ∀ ( _ : ( perms = { f : ( ( Fin ( ( 3 * k ) + 1 ) ) → ℤ ) | ( ∀ ( y : ℕ ) , ( ( 1 ≤ y ) ∧ ( y ≤ ( ( 3 * k ) + 1 ) ) ) → ( ExistsUnique ( fun ( x : ( Fin ( ( 3 * k ) + 1 ) ) ) => ( ( f x ) = y ) ) ) ) } ) ) , ( ( Set.ncard goodperms ) = ( ( Set.ncard perms ) * ( PutnamBench.putnam_2007_a3_solution k ) ) )
```

### `putnam_2007_a4` · `PutnamBench.putnam_2007_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Set ( Polynomial ℝ ) ) ) , ∀ ( repunit : ( ∀ ( x : ℝ ) , Prop ) ) , ∀ ( _ : ∀ ( x : ℝ ) , ( ( repunit x ) ↔ ( ( x > 0 ) ∧ ( ( x = ( Nat.floor x ) ) ∧ ( ∀ d ∈ ( Nat.digits 10 ( Nat.floor x ) ) , ( d = 1 ) ) ) ) ) ) , ∀ ( _ : ( ∀ f : ( Polynomial ℝ ) , ( ( f ∈ S ) ↔ ( ∀ n : ℝ , ( ∀ ( _ : ( repunit n ) ) , ( repunit ( f n ) ) ) ) ) ) ) , ( S = PutnamBench.putnam_2007_a4_solution )
```

### `putnam_2007_a5` · `PutnamBench.putnam_2007_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( G : Type _ ) [ _root_.Group G ] [ Fintype G ] , ∀ ( p n : ℕ ) , ∀ ( _ : ( Nat.Prime p ) ) , ∀ ( _ : ( n = ( Set.encard { g : G | ( ( _root_.orderOf g ) = p ) } ) ) ) , ( ( n = 0 ) ∨ ( p ∣ ( n + 1 ) ) )
```

### `putnam_2008_a1` · `PutnamBench.putnam_2008_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ → ℝ ) ) , ∀ ( _ : ( ∀ ( x y z : ℝ ) , ( ( ( ( f x y ) + ( f y z ) ) + ( f z x ) ) = 0 ) ) ) , depends_only% [ f ] ( ∃ g : ( ℝ → ℝ ) , ∀ ( x y : ℝ ) , ( ( f x y ) = ( ( g x ) - ( g y ) ) ) )
```

### `putnam_2008_a3` · `PutnamBench.putnam_2008_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( a : ( ( Fin n ) → ℕ ) ) , ∀ ( _ : ( ∀ i : ( Fin n ) , ( ( a i ) > 0 ) ) ) , ∀ ( cont : ( ∀ ( s : ( ( Fin n ) → ℕ ) ) , Prop ) ) , ∀ ( _ : ∀ ( s : ( ( Fin n ) → ℕ ) ) , ( ( cont s ) ↔ ( ∃ j k : ( Fin n ) , ( ( j < k ) ∧ ( ¬ ( ( s j ) ∣ ( s k ) ) ) ) ) ) ) , ∀ ( init trans : ( ( ℕ → ( ( Fin n ) → ℕ ) ) → Prop ) ) , ∀ ( _ : ( ∀ P : ( ℕ → ( ( Fin n ) → ℕ ) ) , ( ( init P ) ↔ ( ( P 0 ) = a ) ) ) ) , ∀ ( _ : ( ∀ P : ( ℕ → ( ( Fin n ) → ℕ ) ) , ( ( trans P ) ↔ ( ∀ t : ℕ , ( ∀ ( _ : ( cont ( P t ) ) ) , ( ∃ j k : ( Fin n ) , ( ( j < k ) ∧ ( ( ¬ ( ( P t j ) ∣ ( P t k ) ) ) ∧ ( ( ( P ( t + 1 ) j ) = ( Nat.gcd ( P t j ) ( P t k ) ) ) ∧ ( ( ( P ( t + 1 ) k ) = ( Nat.lcm ( P t j ) ( P t k ) ) ) ∧ ( ∀ i : ( Fin n ) , ∀ ( _ : ( i ≠ j ) ) , ∀ ( _ : ( i ≠ k ) ) , ( ( P ( t + 1 ) i ) = ( P t i ) ) ) ) ) ) ) ) ) ) ) ) ) , depends_only% [ n , a , cont , init , trans ] ( ∃ f : ( ( Fin n ) → ℕ ) , ∀ ( P : ( ℕ → ( ( Fin n ) → ℕ ) ) ) , ∀ ( _ : ( init P ) ) , ∀ ( _ : ( trans P ) ) , ( ∃ t : ℕ , ( ( ¬ ( cont ( P t ) ) ) ∧ ( ( P t ) = f ) ) ) )
```

### `putnam_2008_a4` · `PutnamBench.putnam_2008_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( f = ( fun ( x : ℝ ) => ( if ir_h : ( x ≤ ( Real.exp 1 ) ) then x else ( x * ( f ( Real.log x ) ) ) ) ) ) ) , ( ( ∃ r : ℝ , ( Filter.Tendsto ( fun ( N : ℕ ) => ( ( ∑ n ∈ Finset.range N , ( 1 / ( f ( n + 1 ) ) ) ) : ℝ ) ) Filter.atTop ( nhds r ) ) ) ) ↔ PutnamBench.putnam_2008_a4_solution
```

### `putnam_2008_a5` · `PutnamBench.putnam_2008_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 3 ) ) , ∀ ( f g : ( Polynomial ℝ ) ) , ∀ ( _ : ( ∃ O z : ℂ , ( ( z ≠ 0 ) ∧ ( ∀ ( k : ℕ ) , ( ( 1 ≤ k ) ∧ ( k ≤ n ) ) → ( ( ( f ( k : ℝ ) ) + ( Complex.I * ( g ( k : ℝ ) ) ) ) = ( O + ( z * ( Complex.exp ( ( ( ( Complex.I * 2 ) * Real.pi ) * k ) / n ) ) ) ) ) ) ) ) ) , ( ( ( Polynomial.natDegree f ) ≥ ( IRStatement.natSub n 1 ) ) ∨ ( ( Polynomial.natDegree g ) ≥ ( IRStatement.natSub n 1 ) ) )
```

### `putnam_2008_a6` · `PutnamBench.putnam_2008_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∃ c : ℝ , ( ( c > 0 ) ) ∧ ( ∀ ( G : Type _ ) [ _root_.Group G ] [ Fintype G ] , ∀ ( _ : ( ( Fintype.card G ) > 1 ) ) , ( ∃ s : ( List G ) , ( ( ( List.length s ) ≤ ( c * ( Real.log ( Fintype.card G ) ) ) ) ) ∧ ( ∀ ( g : G ) , ( ∃ t : ( List G ) , ( ( List.Sublist t s ) ∧ ( ( List.prod t ) = g ) ) ) ) ) ) )
```

### `putnam_2009_a1` · `PutnamBench.putnam_2009_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∀ ( f : ( ( ℝ × ℝ ) → ℝ ) ) , ∀ ( _ : ( ∀ ( O v : ( ℝ × ℝ ) ) , ( ∀ ( _ : ( v ≠ ( 0 , 0 ) ) ) , ( ( ( ( ( f ( ( Prod.fst O ) , ( Prod.snd O ) ) ) + ( f ( ( ( Prod.fst O ) + ( Prod.fst v ) ) , ( ( Prod.snd O ) + ( Prod.snd v ) ) ) ) ) + ( f ( ( ( ( Prod.fst O ) + ( Prod.fst v ) ) - ( Prod.snd v ) ) , ( ( ( Prod.snd O ) + ( Prod.snd v ) ) + ( Prod.fst v ) ) ) ) ) + ( f ( ( ( Prod.fst O ) - ( Prod.snd v ) ) , ( ( Prod.snd O ) + ( Prod.fst v ) ) ) ) ) = 0 ) ) ) ) , ∀ ( P : ( ℝ × ℝ ) ) , ( ( f P ) = 0 ) ) ↔ PutnamBench.putnam_2009_a1_solution
```

### `putnam_2009_a2` · `PutnamBench.putnam_2009_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f g h : ( ℝ → ℝ ) ) , ∀ ( a b : ℝ ) , ∀ ( _ : ( ( a < 0 ) ∧ ( 0 < b ) ) ) , ∀ ( _ : ( ( DifferentiableOn ℝ f ( Set.Ioo a b ) ) ∧ ( ( DifferentiableOn ℝ g ( Set.Ioo a b ) ) ∧ ( DifferentiableOn ℝ h ( Set.Ioo a b ) ) ) ) ) , ∀ ( _ : ( ( ∀ ( x : ℝ ) , ( ( a < x ) ∧ ( x < b ) ) → ( ( ( deriv ( f : ℝ → _ ) ) x ) = ( ( ( ( 2 * ( ( f x ) ^ 2 ) ) * ( g x ) ) * ( h x ) ) + ( 1 / ( ( g x ) * ( h x ) ) ) ) ) ) ∧ ( ( f 0 ) = 1 ) ) ) , ∀ ( _ : ( ( ∀ ( x : ℝ ) , ( ( a < x ) ∧ ( x < b ) ) → ( ( ( deriv ( g : ℝ → _ ) ) x ) = ( ( ( ( f x ) * ( ( g x ) ^ 2 ) ) * ( h x ) ) + ( 4 / ( ( f x ) * ( h x ) ) ) ) ) ) ∧ ( ( g 0 ) = 1 ) ) ) , ∀ ( _ : ( ( ∀ ( x : ℝ ) , ( ( a < x ) ∧ ( x < b ) ) → ( ( ( deriv ( h : ℝ → _ ) ) x ) = ( ( ( ( 3 * ( f x ) ) * ( g x ) ) * ( ( h x ) ^ 2 ) ) + ( 1 / ( ( f x ) * ( g x ) ) ) ) ) ) ∧ ( ( h 0 ) = 1 ) ) ) , ( ∃ c d : ℝ , ( ( ( c < 0 ) ∧ ( 0 < d ) ) ) ∧ ( ∀ ( x : ℝ ) , ∀ ( _ : ( ( c < x ) ∧ ( x < d ) ) ) , ( ( f x ) = ( PutnamBench.putnam_2009_a2_solution x ) ) ) )
```

### `putnam_2009_a3` · `PutnamBench.putnam_2009_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( cos_matrix : ( ( n : ℕ ) → ( Matrix ( Fin n ) ( Fin n ) ℝ ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ∀ ( i j : ( Fin n ) ) , ( ( cos_matrix n i j ) = ( Real.cos ( ( 1 + ( n * i ) ) + j ) ) ) ) ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( Matrix.det ( cos_matrix n ) ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_2009_a3_solution ) )
```

### `putnam_2009_a4` · `PutnamBench.putnam_2009_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∀ ( S : ( Set ℚ ) ) , ∀ ( _ : ( 0 ∈ S ) ) , ∀ ( _ : ( ∀ x ∈ S , ( ( ( x + 1 ) ∈ S ) ∧ ( ( x - 1 ) ∈ S ) ) ) ) , ∀ ( _ : ( ∀ x ∈ S , ( ∀ ( _ : ( x ∉ { 0 , 1 } ) ) , ( ( 1 / ( x * ( x - 1 ) ) ) ∈ S ) ) ) ) , ∀ ( r : ℚ ) , ( r ∈ S ) ) ↔ PutnamBench.putnam_2009_a4_solution
```

### `putnam_2009_a5` · `PutnamBench.putnam_2009_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∃ G : Type _ , ∃ x : ( _root_.CommGroup G ) , ∃ t : ( Fintype G ) , ( ( ∏ ( g : G ) , ( _root_.orderOf g ) ) = ( 2 ^ 2009 ) ) ) ) ↔ PutnamBench.putnam_2009_a5_solution
```

Grammar regression for Decade2000A: 4691/4691 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## Decade2000B

SHA-256 of the checked page: `b3fd49641bb381786e4a0b14f86f65b3e6bfae2ffc244ae4e2e281b53862f76c`
SHA-256 of the Lean files that declare its statements: `e6b52ef50e0c77688fb641cfa535a63dafdd9a85c48150345035524a89a6e073`

### `putnam_2000_b1` · `PutnamBench.putnam_2000_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( N : ℕ ) , ∀ ( a b c : ( ( Fin N ) → ℤ ) ) , ∀ ( _ : ( N ≥ 1 ) ) , ∀ ( _ : ( ∀ j : ( Fin N ) , ( ( _root_.Odd ( a j ) ) ∨ ( ( _root_.Odd ( b j ) ) ∨ ( _root_.Odd ( c j ) ) ) ) ) ) , ( ∃ r s t : ℤ , ( ( ( Set.ncard { j : ( Fin N ) | ( _root_.Odd ( ( ( r * ( a j ) ) + ( s * ( b j ) ) ) + ( t * ( c j ) ) ) ) } ) : ℝ ) ≥ ( ( ( 4 * N ) / 7 ) : ℝ ) ) )
```

### `putnam_2000_b2` · `PutnamBench.putnam_2000_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m n : ℕ ) , ∀ ( _ : ( m ≥ 1 ) ) , ∀ ( _ : ( n ≥ m ) ) , ( n ∣ ( ( Nat.gcd m n ) * ( Nat.choose n m ) ) )
```

### `putnam_2000_b3` · `PutnamBench.putnam_2000_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( N : ℕ ) , ∀ ( hN : ( N > 0 ) ) , ∀ ( a : ( ( ↥ ( Calculus.numbersFrom 1 N ) ) → ℝ ) ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( mult : ( ( ℝ → ℝ ) → ℝ → ℕ ) ) , ∀ ( M : ( ℕ → ℕ ) ) , ∀ ( _ : ( ( a ( Subtype.mk N ( Eq.mpr ( _root_.id ( Eq.trans Set.mem_Icc._simp_1 ( Eq.trans ( _root_.congrArg ( _root_.And ( LE.le 1 N ) ) ( Std.le_refl._simp_1 N ) ) ( _root_.and_true ( LE.le 1 N ) ) ) ) ) ( Decidable.byContradiction ( fun h => ( PutnamBenchInput.putnam_2000_b3._proof_1 N hN h ) ) ) ) ) ) ≠ 0 ) ) , ∀ ( _ : ( ∀ t : ℝ , ( ( f t ) = ( ∑ ( j : ↥ ( Set.Icc 1 N ) ) , ( ( a j ) * ( Real.sin ( ( ( 2 * Real.pi ) * j ) * t ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ g : ( ℝ → ℝ ) , ( ∀ t : ℝ , ( ∀ ( _ : ( ∃ c : ℕ , ( ( ( iteratedDeriv c ( g : ℝ → _ ) ) t ) ≠ 0 ) ) ) , ( ( ( ( iteratedDeriv ( mult g t ) ( g : ℝ → _ ) ) t ) ≠ 0 ) ∧ ( ∀ ( k : ℕ ) , k < ( mult g t ) → ( ( ( iteratedDeriv k ( g : ℝ → _ ) ) t ) = 0 ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ k : ℕ , ( ( M k ) = ( ∑' ( t : ↥ ( Set.Ico ( 0 : ℝ ) 1 ) ) , ( mult ( iteratedDeriv k ( f : ℝ → _ ) ) t ) ) ) ) ) , ( ∀ ( i : ℕ ) , ( ∀ ( j : ℕ ) , i ≤ j → ( ( M i ) ≤ ( M j ) ) ) ) ∧ ( ( Filter.Tendsto ( fun ( m : ℕ ) => ( M m ) ) Filter.atTop ( nhds ( 2 * N ) ) ) )
```

### `putnam_2000_b4` · `PutnamBench.putnam_2000_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( _root_.Continuous f ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f ( ( 2 * ( x ^ 2 ) ) - 1 ) ) = ( ( 2 * x ) * ( f x ) ) ) ) ) , ∀ x ∈ ( Set.Icc ( ( - 1 ) : ℝ ) 1 ) , ( ( f x ) = 0 )
```

### `putnam_2000_b5` · `PutnamBench.putnam_2000_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( ℕ → ( Set ℤ ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( Set.Finite ( S n ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ∀ s ∈ ( S n ) , ( s > 0 ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ∀ a : ℤ , ( ( a ∈ ( S ( n + 1 ) ) ) ↔ ( Xor' ( ( a - 1 ) ∈ ( S n ) ) ( a ∈ ( S n ) ) ) ) ) ) ) , ∀ ( n : ℕ ) , ( ∃ ( N : ℕ ) , N ≥ n ∧ ( ( S N ) = ( ( S 0 ) ∪ { M : ℤ | ( ( M - N ) ∈ ( S 0 ) ) } ) ) )
```

### `putnam_2001_b1` · `PutnamBench.putnam_2001_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( _ : ( _root_.Even n ) ) , ∀ ( nums : ( ( Fin n ) → ( Fin n ) → ℤ ) ) , ∀ ( colors : ( ( Fin n ) → ( Fin n ) → ( Fin 2 ) ) ) , ∀ ( _ : ( ∀ ( k l : ( Fin n ) ) , ( ( nums k l ) = ( ( ( k * n ) + l ) + 1 ) ) ) ) , ∀ ( _ : ( ∀ k : ( Fin n ) , ( ( ∑ ( l : Fin n ) , ( if ir_h : ( ( colors k l ) = 0 ) then 1 else 0 ) ) = ( IRStatement.natDiv n 2 ) ) ) ) , ∀ ( _ : ( ∀ l : ( Fin n ) , ( ( ∑ ( k : Fin n ) , ( if ir_h : ( ( colors k l ) = 0 ) then 1 else 0 ) ) = ( IRStatement.natDiv n 2 ) ) ) ) , ( ( ∑ ( k : Fin n ) , ( ∑ ( l : Fin n ) , ( if ir_h : ( ( colors k l ) = 0 ) then ( nums k l ) else 0 ) ) ) = ( ∑ ( k : Fin n ) , ( ∑ ( l : Fin n ) , ( if ir_h : ( ( colors k l ) = 1 ) then ( nums k l ) else 0 ) ) ) )
```

### `putnam_2001_b2` · `PutnamBench.putnam_2001_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x y : ℝ ) , ∀ ( _ : ( x ≠ 0 ) ) , ∀ ( _ : ( y ≠ 0 ) ) , ∀ ( eq1 eq2 : Prop ) , ∀ ( _ : ( eq1 ↔ ( ( ( 1 / x ) + ( 1 / ( 2 * y ) ) ) = ( ( ( x ^ 2 ) + ( 3 * ( y ^ 2 ) ) ) * ( ( 3 * ( x ^ 2 ) ) + ( y ^ 2 ) ) ) ) ) ) , ∀ ( _ : ( eq2 ↔ ( ( ( 1 / x ) - ( 1 / ( 2 * y ) ) ) = ( 2 * ( ( y ^ 4 ) - ( x ^ 4 ) ) ) ) ) ) , ( ( eq1 ∧ eq2 ) ) ↔ ( ( x , y ) ∈ PutnamBench.putnam_2001_b2_solution )
```

### `putnam_2001_b3` · `PutnamBench.putnam_2001_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∑' ( n : ↥ ( Set.Ici ( 1 : ℕ ) ) ) , ( ( ( ( 2 ^ ( _root_.round ( Real.sqrt n ) ) ) + ( 2 ^ ( - ( _root_.round ( Real.sqrt n ) ) ) ) ) / ( 2 ^ ( n : ℝ ) ) ) : ℝ ) ) = PutnamBench.putnam_2001_b3_solution )
```

### `putnam_2001_b4` · `PutnamBench.putnam_2001_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Set ℚ ) ) , ∀ ( _ : @Eq ( Set ℚ ) S ( ( ( Set.univ : Set ℚ ) \ { ( - 1 ) , 0 , 1 } ) ) ) , ∀ ( f : ( S → S ) ) , ∀ ( _ : ( ∀ x : ( ↥ S ) , ( ( ( f x ) : ℚ ) = ( x - ( 1 / x ) ) ) ) ) , ( ( ( ⋂ n ∈ { m : ℕ | ( m ≥ 1 ) } , ( Set.image ( Nat.iterate f n ) ( Set.univ : Set ( ↥ S ) ) ) ) = ∅ ) ↔ PutnamBench.putnam_2001_b4_solution )
```

### `putnam_2001_b5` · `PutnamBench.putnam_2001_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( g : ( ℝ → ℝ ) ) , ∀ ( _ : ( ( 0 < a ) ∧ ( a < ( 1 / 2 ) ) ∧ ( ( 0 < b ) ∧ ( b < ( 1 / 2 ) ) ) ) ) , ∀ ( _ : ( _root_.Continuous g ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( g ( g x ) ) = ( ( a * ( g x ) ) + ( b * x ) ) ) ) ) , depends_only% [ a , b , g ] ( ∃ c : ℝ , ∀ ( x : ℝ ) , ( ( g x ) = ( c * x ) ) )
```

### `putnam_2001_b6` · `PutnamBench.putnam_2001_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∀ ( a : ( ℤ → ℝ ) ) , ∀ ( _ : ( ∀ n : ℤ , ∀ ( _ : ( n ≥ 1 ) ) , ( ( 0 < ( a n ) ) ∧ ( ( a n ) < ( a ( n + 1 ) ) ) ) ) ) , ∀ ( _ : ( Filter.Tendsto ( fun ( n : ℤ ) => ( ( a ( n + 1 ) ) / ( n + 1 ) ) ) Filter.atTop ( nhds 0 ) ) ) , ( Set.Infinite { n : ℤ | ( ( n > 0 ) ∧ ( ∀ ( i : ℤ ) , ( ( 1 ≤ i ) ∧ ( i ≤ ( n - 1 ) ) ) → ( ( ( a ( n - i ) ) + ( a ( n + i ) ) ) < ( 2 * ( a n ) ) ) ) ) } ) ) ↔ PutnamBench.putnam_2001_b6_solution
```

### `putnam_2002_b3` · `PutnamBench.putnam_2002_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( e : ℝ ) , ∀ ( _ : @Eq ℝ e ( ( Real.exp 1 ) ) ) , ∀ ( f : ( ℤ → ℝ ) ) , ∀ ( _ : @Eq ( ℤ → ℝ ) f ( fun n => ( ( 1 / e ) - ( ( 1 - ( 1 / n ) ) ^ n ) ) ) ) , ∀ ( n : ℤ ) , ∀ ( _ : ( n > 1 ) ) , ( ( ( 1 / ( ( 2 * n ) * e ) ) < ( f n ) ) ∧ ( ( f n ) < ( 1 / ( n * e ) ) ) )
```

### `putnam_2002_b5` · `PutnamBench.putnam_2002_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∃ n : ℕ , ( ( Set.ncard { b : ℕ | ( ( b ≥ 1 ) ∧ ( ( ( List.length ( Nat.digits b n ) ) = 3 ) ∧ ( List.Palindrome ( Nat.digits b n ) ) ) ) } ) ≥ 2002 ) )
```

### `putnam_2002_b6` · `PutnamBench.putnam_2002_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ℕ ) , ∀ ( _ : ( Nat.Prime p ) ) , ∀ ( M : ( Matrix ( Fin 3 ) ( Fin 3 ) ( MvPolynomial ( Fin 3 ) ℤ ) ) ) , ∀ ( _ : ( M = ( fun ( r c : ( Fin 3 ) ) => ( ( Calculus.HasVariables.x c ) ^ ( p ^ ( r : ℕ ) ) ) ) ) ) , ∀ ( cong : ( ∀ ( q : ℕ ) ( _ : ( ( MvPolynomial ( Fin 3 ) ℤ ) × ( MvPolynomial ( Fin 3 ) ℤ ) ) ) , Prop ) ) , ∀ ( _ : cong = ( fun ( q : ℕ ) ( ( f , g ) : ( ( MvPolynomial ( Fin 3 ) ℤ ) × ( MvPolynomial ( Fin 3 ) ℤ ) ) ) => ( ∀ n : ( _root_.Finsupp ( Fin 3 ) ℕ ) , ( Int.ModEq q ( ( AddMonoidAlgebra.coeff f ) n ) ( ( AddMonoidAlgebra.coeff g ) n ) ) ) ) ) , ( ∃ S : ( Finset ( MvPolynomial ( Fin 3 ) ℤ ) ) , ( ( cong p ( ( Matrix.det M ) , ( ∏ s ∈ S , s ) ) ) ) ∧ ( ∀ s ∈ S , ( ∃ a b c : ℤ , ( s = ( ( ( a * ( Calculus.HasVariables.x 0 ) ) + ( b * ( Calculus.HasVariables.x 1 ) ) ) + ( c * ( Calculus.HasVariables.x 2 ) ) ) ) ) ) )
```

### `putnam_2003_b1` · `PutnamBench.putnam_2003_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∃ a b c d : ( Polynomial ℝ ) , ∀ ( x y : ℝ ) , ( ( ( 1 + ( x * y ) ) + ( ( x ^ 2 ) * ( y ^ 2 ) ) ) = ( ( ( a x ) * ( c y ) ) + ( ( b x ) * ( d y ) ) ) ) ) ) ↔ PutnamBench.putnam_2003_b1_solution
```

### `putnam_2003_b2` · `PutnamBench.putnam_2003_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( seq : ( ℕ → ( ℕ → ℚ ) ) ) , ∀ ( _ : ( ∀ ( j : ℕ ) , ( ( 1 ≤ j ) ∧ ( j ≤ n ) ) → ( ( seq 0 j ) = ( 1 / j ) ) ) ) , ∀ ( _ : ( ∀ ( k : ℕ ) , ( ( 1 ≤ k ) ∧ ( k ≤ ( IRStatement.natSub n 1 ) ) ) → ( ∀ ( j : ℕ ) , ( ( 1 ≤ j ) ∧ ( j ≤ ( IRStatement.natSub n k ) ) ) → ( ( seq k j ) = ( ( ( seq ( IRStatement.natSub k 1 ) j ) + ( seq ( IRStatement.natSub k 1 ) ( j + 1 ) ) ) / 2 ) ) ) ) ) , ( ( seq ( IRStatement.natSub n 1 ) 1 ) < ( 2 / n ) )
```

### `putnam_2003_b3` · `PutnamBench.putnam_2003_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ( ( Nat.factorial n ) = ( ∏ i ∈ Finset.Icc 1 n , ( List.foldl Nat.lcm 1 ( List.map ( fun x => ( x + 1 ) ) ( List.range ( Nat.floor ( IRStatement.natDiv n i ) ) ) ) ) ) )
```

### `putnam_2003_b4` · `PutnamBench.putnam_2003_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( a b c d e : ℤ ) , ∀ ( r1 r2 r3 r4 : ℝ ) , ∀ ( _ : ( a ≠ 0 ) ) , ∀ ( _ : ( ∀ z : ℝ , ( ( f z ) = ( ( ( ( ( a * ( z ^ 4 ) ) + ( b * ( z ^ 3 ) ) ) + ( c * ( z ^ 2 ) ) ) + ( d * z ) ) + e ) ) ) ) , ∀ ( _ : ( ∀ z : ℝ , ( ( f z ) = ( ( ( ( a * ( z - r1 ) ) * ( z - r2 ) ) * ( z - r3 ) ) * ( z - r4 ) ) ) ) ) , ∀ ( _ : ( ( ¬ ( _root_.Irrational ( r1 + r2 ) ) ) ∧ ( ( r1 + r2 ) ≠ ( r3 + r4 ) ) ) ) , ( ¬ ( _root_.Irrational ( r1 * r2 ) ) )
```

### `putnam_2003_b5` · `PutnamBench.putnam_2003_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A B C : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , let D := ( Dist.dist A B ) ; ∀ ( _ : ( ( ( Dist.dist 0 A ) = 1 ) ∧ ( ( ( Dist.dist 0 B ) = 1 ) ∧ ( ( ( Dist.dist 0 C ) = 1 ) ∧ ( ( D = ( Dist.dist A C ) ) ∧ ( ( D = ( Dist.dist B C ) ) ∧ ( D ≠ 0 ) ) ) ) ) ) ) , depends_only% [ A , B , C ] ( ∃ f : ( ℝ → ℝ ) , ∀ ( P : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∀ ( _ : ( ( Dist.dist 0 P ) < 1 ) ) , ( ∃ X Y Z : ( EuclideanSpace ℝ ( Fin 2 ) ) , ( ( ( Dist.dist X Y ) = ( Dist.dist P A ) ) ∧ ( ( ( Dist.dist Y Z ) = ( Dist.dist P B ) ) ∧ ( ( ( Dist.dist X Z ) = ( Dist.dist P C ) ) ∧ ( ( Calculus.area ( convexHull ℝ { X , Y , Z } ) ) = ( f ( Dist.dist 0 P ) ) ) ) ) ) ) )
```

### `putnam_2003_b6` · `PutnamBench.putnam_2003_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( _root_.Continuous f ) ) , ( ( intervalIntegral ( fun ( x : ℝ ) => ( intervalIntegral ( fun ( y : ℝ ) => ( abs ( ( f x ) + ( f y ) ) ) ) 0 1 MeasureTheory.volume ) ) 0 1 MeasureTheory.volume ) ≥ ( intervalIntegral ( fun ( x : ℝ ) => ( abs ( f x ) ) ) 0 1 MeasureTheory.volume ) )
```

### `putnam_2004_b1` · `PutnamBench.putnam_2004_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( P : ( Polynomial ℤ ) ) , ∀ ( r : ℚ ) , ∀ ( _ : ( ( Polynomial.degree P ) = n ) ) , ∀ ( _ : ( ( P r ) = 0 ) ) , ∀ i ∈ ( Finset.range n ) , ( ∃ m : ℤ , ( m = ( ∑ j ∈ Finset.range ( i + 1 ) , ( ( Polynomial.coeff P ( IRStatement.natSub n j ) ) * ( r ^ ( IRStatement.natSub ( i + 1 ) j ) ) ) ) ) )
```

### `putnam_2004_b2` · `PutnamBench.putnam_2004_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m n : ℕ ) , ∀ ( _ : ( ( m > 0 ) ∧ ( n > 0 ) ) ) , ( ( ( ( Nat.factorial ( m + n ) ) / ( ( m + n ) ^ ( m + n ) ) ) : ℚ ) < ( ( ( ( Nat.factorial m ) / ( m ^ m ) ) * ( ( Nat.factorial n ) / ( n ^ n ) ) ) : ℚ ) )
```

### `putnam_2004_b4` · `PutnamBench.putnam_2004_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 2 ) ) , ∀ ( R Rk : ( ℕ → ( ℂ → ℂ ) ) ) , ∀ ( _ : ( ( ( R 0 ) = _root_.id ) ∧ ( ∀ k : ℕ , ( ( R ( k + 1 ) ) = ( ( Rk ( k + 1 ) ) ∘ ( R k ) ) ) ) ) ) , ∀ ( _ : ( Rk = ( fun ( k : ℕ ) ( Q : ℂ ) => ( k + ( ( Complex.exp ( ( ( Complex.I * 2 ) * Real.pi ) / n ) ) * ( Q - k ) ) ) ) ) ) , ( ( R n ) = ( PutnamBench.putnam_2004_b4_solution n ) )
```

### `putnam_2004_b5` · `PutnamBench.putnam_2004_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( xprod : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ ( x : ℝ ) , ( ( 0 < x ) ∧ ( x < 1 ) ) → ( Filter.Tendsto ( fun ( N : ℕ ) => ( ( ∏ n ∈ Finset.range N , ( ( ( 1 + ( x ^ ( n + 1 ) ) ) / ( 1 + ( x ^ n ) ) ) ^ ( x ^ n ) ) ) : ℝ ) ) Filter.atTop ( nhds ( xprod x ) ) ) ) ) , ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( xprod x ) : ℝ ) ) ( nhdsWithin 1 { x : ℝ | x < 1 } ) ( nhds PutnamBench.putnam_2004_b5_solution ) )
```

### `putnam_2004_b6` · `PutnamBench.putnam_2004_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A B : ( Set ℕ ) ) , ∀ ( N : ( ℝ → ℕ ) ) , ∀ ( b : ( ℕ → ℕ ) ) , ∀ ( _ : ( Set.Nonempty A ) ) , ∀ ( _ : ( ∀ a ∈ A , ( a > 0 ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( N x ) = ( Set.encard { a : ( ↥ A ) | ( a ≤ x ) } ) ) ) ) , ∀ ( _ : ( B = { b' : ℕ | ( ( b' > 0 ) ∧ ( ∃ a ∈ A , ∃ a' ∈ A , ( b' = ( IRStatement.natSub a a' ) ) ) ) } ) ) , ∀ ( _ : ( ( Set.range b = B ) ∧ ( ∀ i : ℕ , ( ( b i ) < ( b ( i + 1 ) ) ) ) ) ) , ∀ ( _ : ( ∀ r : ℕ , ( ∃ i : ℕ , ( ( IRStatement.natSub ( b ( i + 1 ) ) ( b i ) ) ≥ r ) ) ) ) , ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( ( N x ) / x ) : ℝ ) ) Filter.atTop ( nhds 0 ) )
```

### `putnam_2005_b1` · `PutnamBench.putnam_2005_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( PutnamBench.putnam_2005_b1_solution ≠ 0 ) ) ∧ ( ( ∀ a : ℝ , ( ( PutnamBench.putnam_2005_b1_solution ( fun n => ( if ir_h : ( n = 0 ) then ( Int.floor a ) else ( Int.floor ( 2 * a ) ) ) ) ) = 0 ) ) )
```

### `putnam_2005_b2` · `PutnamBench.putnam_2005_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { ( n , k ) : ( ℕ × ( ℕ → ℤ ) ) | ( ( n > 0 ) ∧ ( ( ∀ i ∈ ( Finset.range n ) , ( ( k i ) > 0 ) ) ∧ ( ( ( ∑ i ∈ Finset.range n , ( k i ) ) = ( ( 5 * n ) - 4 ) ) ∧ ( ( ∑ ( i : ↥ ( Finset.range n ) ) , ( 1 / ( ( k i ) : ℝ ) ) ) = 1 ) ) ) ) } = PutnamBench.putnam_2005_b2_solution )
```

### `putnam_2005_b3` · `PutnamBench.putnam_2005_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ∀ ( _ : ( x > 0 ) ) , ( 0 < ( f x ) ) ) ) , ∀ ( _ : ( DifferentiableOn ℝ f ( Set.Ioi ( 0 : ℝ ) ) ) ) , ( ( ∃ a : ℝ , ( ( a > 0 ) ) ∧ ( ∀ ( x : ℝ ) , ∀ ( _ : ( x > 0 ) ) , ( ( ( deriv ( f : ℝ → _ ) ) ( a / x ) ) = ( x / ( f x ) ) ) ) ) ) ↔ ( f ∈ PutnamBench.putnam_2005_b3_solution )
```

### `putnam_2005_b4` · `PutnamBench.putnam_2005_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m n : ℤ ) , ∀ ( _ : ( ( m > 0 ) ∧ ( n > 0 ) ) ) , ∀ ( f : ( ℤ → ℤ → ℕ ) ) , ∀ ( _ : ( ∀ m' : ℤ , ∀ ( _ : ( m' > 0 ) ) , ( ∀ n' : ℤ , ∀ ( _ : ( n' > 0 ) ) , ( ( f m' n' ) = ( Set.encard { x : ( ( ↥ ( Finset.Icc 1 n' ) ) → ℤ ) | ( ( ∑ ( i : ↥ ( Finset.Icc 1 n' ) ) , ( abs ( x i ) ) ) ≤ m' ) } ) ) ) ) ) , ( ( f m n ) = ( f n m ) )
```

### `putnam_2005_b5` · `PutnamBench.putnam_2005_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( P : ( MvPolynomial ( Fin n ) ℝ ) ) , ∀ ( _ : ( ( ∑ ( i : Fin n ) , ( Nat.iterate ( MvPolynomial.pderiv i ) 2 P ) ) = 0 ) ) , ∀ ( _ : ( ( ∑ ( i : Fin n ) , ( ( MvPolynomial.X i ) ^ 2 ) ) ∣ P ) ) , ( P = 0 )
```

### `putnam_2005_b6` · `PutnamBench.putnam_2005_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( ν : ( ( Equiv.Perm ( Fin n ) ) → ℕ ) ) , ∀ ( _ : ( n ≥ 1 ) ) , ∀ ( _ : ( ∀ p : ( Equiv.Perm ( Fin n ) ) , ( ( ν p ) = ( Set.encard { i : ( Fin n ) | ( ( p i ) = i ) } ) ) ) ) , ( ( ( ∑ ( p : ( Equiv.Perm ( Fin n ) ) ) , ( ( Units.val ( Equiv.Perm.signAux p ) ) / ( ( ν p ) + 1 ) ) ) : ℝ ) = ( ( ( ( - 1 ) ^ ( n + 1 ) ) * ( n / ( n + 1 ) ) ) : ℝ ) )
```

### `putnam_2006_b1` · `PutnamBench.putnam_2006_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( curve : _ ) , ∀ ( _ : curve = { ( x , y ) : ( ℝ × ℝ ) | ( ( ( ( x ^ 3 ) + ( ( 3 * x ) * y ) ) + ( y ^ 3 ) ) = 1 ) } ) , ∀ ( equilateral : ( ( Set ( ℝ × ℝ ) ) → Prop ) ) , ∀ ( _ : ∀ ( S : ( Set ( ℝ × ℝ ) ) ) , ( equilateral S ↔ ( ( ( Set.encard S ) = 3 ) ∧ ( ∃ d : ℝ , ( ∀ P ∈ S , ∀ Q ∈ S , ( ∀ ( _ : ( P ≠ Q ) ) , ( ( Real.sqrt ( ( ( ( Prod.fst P ) - ( Prod.fst Q ) ) ^ 2 ) + ( ( ( Prod.snd P ) - ( Prod.snd Q ) ) ^ 2 ) ) ) = d ) ) ) ) ) ) ) , ( ( ExistsUnique ( fun ( S : ( Set ( ℝ × ℝ ) ) ) => ( ( S ⊆ curve ) ∧ ( equilateral S ) ) ) ) ) ∧ ( ( ∃ ( S : Set _ ) , ( S ⊆ curve ) ∧ ( ( ( equilateral S ) ∧ ( ( Calculus.area ( convexHull ℝ S ) ) = PutnamBench.putnam_2006_b1_solution ) ) ) ) )
```

### `putnam_2006_b2` · `PutnamBench.putnam_2006_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( X : ( Finset ℝ ) ) , ∀ ( _ : ( ( Finset.card X ) = n ) ) , ( ∃ S : ( Finset ℝ ) , ( ( S ⊆ X ) ) ∧ ( ( ( S ≠ ∅ ) ) ∧ ( ( ∃ m : ℤ , ( ( abs ( m + ( ∑ s ∈ S , s ) ) ) ≤ ( 1 / ( n + 1 ) ) ) ) ) ) )
```

### `putnam_2006_b3` · `PutnamBench.putnam_2006_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( IsLinearPartition : ( ∀ ( S : ( Finset ( ( Fin 2 ) → ℝ ) ) ) ( AB : ( Finset ( Finset ( ( Fin 2 ) → ℝ ) ) ) ) , Prop ) ) , ∀ ( _ : ∀ ( S : ( Finset ( ( Fin 2 ) → ℝ ) ) ) ( AB : ( Finset ( Finset ( ( Fin 2 ) → ℝ ) ) ) ) , ( ( IsLinearPartition S AB ) ↔ ( ( ( Finset.card AB ) = 2 ) ∧ ( ∃ A ∈ AB , ∃ B ∈ AB , ( ( A ≠ B ) ∧ ( ( ( A ∪ B ) = S ) ∧ ( ( ( A ∩ B ) = ∅ ) ∧ ( ∃ m b : ℝ , ( ( ∀ p ∈ A , ( ( p 1 ) > ( ( m * ( p 0 ) ) + b ) ) ) ∧ ( ∀ p ∈ B , ( ( p 1 ) < ( ( m * ( p 0 ) ) + b ) ) ) ) ) ) ) ) ) ) ) ) , ∀ ( L : ( ( Finset ( ( Fin 2 ) → ℝ ) ) → ℕ ) ) , ∀ ( _ : ( ∀ S : ( Finset ( ( Fin 2 ) → ℝ ) ) , ( ( L S ) = ( Set.encard { AB : ( Finset ( Finset ( ( Fin 2 ) → ℝ ) ) ) | ( IsLinearPartition S AB ) } ) ) ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ( IsGreatest { x : ℕ | ( ∃ S : ( Finset ( ( Fin 2 ) → ℝ ) ) , ∃ ( _ : ( ( Finset.card S ) = n ) ) , ( ( L S ) = x ) ) } ( PutnamBench.putnam_2006_b3_solution n ) )
```

### `putnam_2006_b4` · `PutnamBench.putnam_2006_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n k : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( _ : ( k ≤ n ) ) , ∀ ( Z : _ ) , ∀ ( _ : Z = { P : ( ( Fin n ) → ℝ ) | ( ∀ j : ( Fin n ) , ( ( ( P j ) = 0 ) ∨ ( ( P j ) = 1 ) ) ) } ) , ( IsGreatest { y : ℕ | ( ∃ V : ( _root_.Submodule ℝ ( ( Fin n ) → ℝ ) ) , ( ( ( Module.rank ℝ V ) = k ) ∧ ( ( Set.ncard ( Z ∩ V ) ) = y ) ) ) } ( PutnamBench.putnam_2006_b4_solution k ) )
```

### `putnam_2006_b5` · `PutnamBench.putnam_2006_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( I J : ( ( ℝ → ℝ ) → ℝ ) ) , ∀ ( _ : ( I = ( fun ( f : ( ℝ → ℝ ) ) => ( intervalIntegral ( fun ( x : ℝ ) => ( ( x ^ 2 ) * ( f x ) ) ) 0 1 MeasureTheory.volume ) ) ) ) , ∀ ( _ : ( J = ( fun ( f : ( ℝ → ℝ ) ) => ( intervalIntegral ( fun ( x : ℝ ) => ( x * ( ( f x ) ^ 2 ) ) ) 0 1 MeasureTheory.volume ) ) ) ) , ( IsGreatest { y : ℝ | ( ∃ f : ( ℝ → ℝ ) , ( ( _root_.ContinuousOn f ( Set.Icc ( 0 : ℝ ) 1 ) ) ∧ ( ( ( I f ) - ( J f ) ) = y ) ) ) } PutnamBench.putnam_2006_b5_solution )
```

### `putnam_2006_b6` · `PutnamBench.putnam_2006_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k : ℕ ) , ∀ ( _ : ( k > 1 ) ) , ∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( a 0 ) > 0 ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( a ( n + 1 ) ) = ( ( a n ) + ( 1 / ( ( a n ) ^ ( 1 / ( k : ℝ ) ) ) ) ) ) ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ( ( a n ) ^ ( k + 1 ) ) / ( n ^ k ) ) : ℝ ) ) Filter.atTop ( nhds ( PutnamBench.putnam_2006_b6_solution k ) ) )
```

### `putnam_2007_b1` · `PutnamBench.putnam_2007_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( Polynomial ℤ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( Polynomial.coeff f n ) ≥ 0 ) ) ) , ∀ ( _ : ( ∃ n : ℕ , ( ( n > 0 ) ∧ ( ( Polynomial.coeff f n ) > 0 ) ) ) ) , ∀ ( n : ℤ ) , ∀ ( _ : ( n > 0 ) ) , ( ( ( f n ) ∣ ( f ( ( f n ) + 1 ) ) ) ↔ ( n = 1 ) )
```

### `putnam_2007_b2` · `PutnamBench.putnam_2007_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ContDiffOn ℝ 1 f ( Set.Icc ( 0 : ℝ ) 1 ) ) ) , ∀ ( _ : ( ( intervalIntegral ( fun ( x : ℝ ) => ( f x ) ) 0 1 MeasureTheory.volume ) = 0 ) ) , ∀ ( M : ℝ ) , ∀ ( _ : ( ∃ x ∈ ( Set.Icc ( 0 : ℝ ) 1 ) , ( ( abs ( ( deriv ( f : ℝ → _ ) ) x ) ) = M ) ) ) , ∀ ( _ : ( ∀ x ∈ ( Set.Icc ( 0 : ℝ ) 1 ) , ( ( abs ( ( deriv ( f : ℝ → _ ) ) x ) ) ≤ M ) ) ) , ∀ ( α : ℝ ) , ∀ ( _ : ( ( 0 < α ) ∧ ( α < 1 ) ) ) , ( ( abs ( intervalIntegral ( fun ( x : ℝ ) => ( f x ) ) 0 α MeasureTheory.volume ) ) ≤ ( ( 1 / 8 ) * M ) )
```

### `putnam_2007_b3` · `PutnamBench.putnam_2007_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( x 0 ) = 1 ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( x ( n + 1 ) ) = ( ( 3 * ( x n ) ) + ( Int.floor ( ( x n ) * ( Real.sqrt 5 ) ) ) ) ) ) ) , ( ( x 2007 ) = PutnamBench.putnam_2007_b3_solution )
```

### `putnam_2007_b4` · `PutnamBench.putnam_2007_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ( ( Set.ncard { ( P , Q ) : ( ( Polynomial ℝ ) × ( Polynomial ℝ ) ) | ( ( ( ( P ^ 2 ) + ( Q ^ 2 ) ) = ( ( Polynomial.X ^ ( 2 * n ) ) + 1 ) ) ∧ ( ( Polynomial.degree P ) > ( Polynomial.degree Q ) ) ) } ) = ( PutnamBench.putnam_2007_b4_solution n ) )
```

### `putnam_2007_b5` · `PutnamBench.putnam_2007_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k : ℕ ) , ∀ ( _ : ( k > 0 ) ) , depends_only% [ k ] ( ∃ P : ( ( ↥ ( Finset.range k ) ) → ( Polynomial ℝ ) ) , ∀ ( n : ℤ ) , ( ( ( Int.floor ( ( n : ℝ ) / k ) ) ^ k ) = ( ∑ ( i : ↥ ( Finset.range k ) ) , ( ( Polynomial.eval ( n : ℝ ) ( P i ) ) * ( ( Int.floor ( ( n : ℝ ) / k ) ) ^ ( i : ℕ ) ) ) ) ) )
```

### `putnam_2007_b6` · `PutnamBench.putnam_2007_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℕ → ℕ ) ) , ∀ ( _ : @Eq ( ℕ → ℕ ) f ( fun n => ( Set.ncard { M : ( _root_.Multiset ℕ ) | ( ( ( Multiset.sum M ) = ( Nat.factorial n ) ) ∧ ( ∀ m ∈ M , ( ∃ ( k : ℕ ) , ( ( 1 ≤ k ) ∧ ( k ≤ n ) ) ∧ ( m = ( Nat.factorial k ) ) ) ) ) } ) ) ) , depends_only% [ f ] ( ∃ C : ℝ , ∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 2 ) ) , ( ( ( ( n ^ ( ( ( n ^ 2 ) / 2 ) - ( C * n ) ) ) * ( Real.exp ( ( - ( n ^ 2 ) ) / 4 ) ) ) ≤ ( f n ) ) ∧ ( ( f n ) ≤ ( ( n ^ ( ( ( n ^ 2 ) / 2 ) + ( C * n ) ) ) * ( Real.exp ( ( - ( n ^ 2 ) ) / 4 ) ) ) ) ) )
```

### `putnam_2008_b1` · `PutnamBench.putnam_2008_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsGreatest { n : ℕ | ( ∃ c : ( EuclideanSpace ℝ ( Fin 2 ) ) , ∃ r : ℝ , ( ( ¬ ( PutnamBench.is_rational_point ( WithLp.ofLp c ) ) ) ∧ ( ( Set.ncard { p ∈ ( PutnamBench.real_circle c r ) | ( PutnamBench.is_rational_point ( WithLp.ofLp p ) ) } ) = n ) ) ) } PutnamBench.putnam_2008_b1_solution )
```

### `putnam_2008_b2` · `PutnamBench.putnam_2008_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( F : ( ℕ → ( ℝ → ℝ ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( F 0 x ) = ( Real.log x ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ∀ x : ℝ , ∀ ( _ : ( x > 0 ) ) , ( ( F ( n + 1 ) x ) = ( Calculus.integralOver ( Set.Ioo ( 0 : ℝ ) x ) ( fun t => ( F n t ) ) ) ) ) ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ( ( Nat.factorial n ) * ( F n 1 ) ) / ( Real.log n ) ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_2008_b2_solution ) )
```

### `putnam_2008_b3` · `PutnamBench.putnam_2008_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( H : _ ) , ∀ ( _ : H = { P : ( EuclideanSpace ℝ ( Fin 4 ) ) | ( ∀ i : ( Fin ( 3 + 1 ) ) , ( ( abs ( P i ) ) ≤ ( 1 / 2 ) ) ) } ) , ∀ ( contains : ( ∀ ( r : ℝ ) , Prop ) ) , ∀ ( _ : ∀ ( r : ℝ ) , ( ( contains r ) ↔ ( ∃ A : ( _root_.AffineSubspace ℝ ( EuclideanSpace ℝ ( Fin 4 ) ) ) , ∃ C : ( EuclideanSpace ℝ ( Fin 4 ) ) , ( ( C ∈ A ) ∧ ( ( ( Module.finrank ℝ ( AffineSubspace.direction A ) ) = 2 ) ∧ ( ( ( Metric.sphere C r ) ∩ A ) ⊆ H ) ) ) ) ) ) , ( IsGreatest contains PutnamBench.putnam_2008_b3_solution )
```

### `putnam_2008_b4` · `PutnamBench.putnam_2008_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ℕ ) , ∀ ( _ : ( Nat.Prime p ) ) , ∀ ( h : ( Polynomial ℤ ) ) , ∀ ( _ : ( ∀ ( i j : ( ↥ ( Finset.range ( p ^ 2 ) ) ) ) , ( ∀ ( _ : ( Int.ModEq ( p ^ 2 ) ( h i ) ( h j ) ) ) , ( i = j ) ) ) ) , ∀ ( i j : ( ↥ ( Finset.range ( p ^ 3 ) ) ) ) , ∀ ( _ : ( Int.ModEq ( p ^ 3 ) ( h i ) ( h j ) ) ) , ( i = j )
```

### `putnam_2008_b5` · `PutnamBench.putnam_2008_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( fqsat : ( ∀ ( f : ( ℝ → ℝ ) ) ( q : ℚ ) , Prop ) ) , ∀ ( _ : ∀ ( f : ( ℝ → ℝ ) ) ( q : ℚ ) , ( ( fqsat f q ) ↔ ( ( ContDiff ℝ 1 f ) ∧ ( ∃ p : ℚ , ( ( p = ( f q ) ) ∧ ( ( Rat.den p ) = ( Rat.den q ) ) ) ) ) ) ) , ∀ ( f : ( ℝ → ℝ ) ) , ( ∀ ( q : ℚ ) , ( fqsat f q ) ) ↔ ( f ∈ PutnamBench.putnam_2008_b5_solution )
```

### `putnam_2008_b6` · `PutnamBench.putnam_2008_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n k : ℕ ) , ∀ ( _ : ( ( n > 0 ) ∧ ( k > 0 ) ) ) , ( _root_.Odd ( Set.ncard { s : ( Equiv.Perm ( Fin n ) ) | ( PutnamBench.klimited k n s ) } ) ) ↔ ( ( ( Nat.ModEq ( ( 2 * k ) + 1 ) n 0 ) ∨ ( Nat.ModEq ( ( 2 * k ) + 1 ) n 1 ) ) )
```

### `putnam_2009_b1` · `PutnamBench.putnam_2009_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( expressible : ( ℚ → Prop ) ) , ∀ ( _ : ∀ ( q : ℚ ) , ( expressible q ↔ ( ∃ k m : ℕ , ∃ a : ( ( Fin k ) → ℕ ) , ∃ b : ( ( Fin m ) → ℕ ) , ( ( ∀ i : ( Fin k ) , ( Nat.Prime ( a i ) ) ) ∧ ( ( ∀ j : ( Fin m ) , ( Nat.Prime ( b j ) ) ) ∧ ( q = ( ( ∏ ( i : Fin k ) , ( Nat.factorial ( a i ) ) ) / ( ∏ ( j : Fin m ) , ( Nat.factorial ( b j ) ) ) ) ) ) ) ) ) ) , ∀ ( q : ℚ ) , ∀ ( _ : ( q > 0 ) ) , ( expressible q )
```

### `putnam_2009_b2` · `PutnamBench.putnam_2009_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { c : ℝ | ( ∃ s : ( ℕ → ℝ ) , ( ( ( s 0 ) = 0 ) ∧ ( ( _root_.StrictMono s ) ∧ ( ∃ n : ℕ , ( ( ( s n ) = 1 ) ∧ ( ( ∑ i ∈ Finset.range n , ( ( ( s ( i + 1 ) ) ^ 3 ) - ( ( s i ) * ( ( s ( i + 1 ) ) ^ 2 ) ) ) ) = c ) ) ) ) ) ) } = PutnamBench.putnam_2009_b2_solution )
```

### `putnam_2009_b3` · `PutnamBench.putnam_2009_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( mediocre : ( ∀ ( n : ℤ ) ( S : ( Set ℤ ) ) , Prop ) ) , ∀ ( _ : ∀ ( n : ℤ ) ( S : ( Set ℤ ) ) , ( ( mediocre n S ) ↔ ( ( S ⊆ ( Calculus.numbersFrom 1 n ) ) ∧ ( ∀ a ∈ S , ∀ b ∈ S , ( ∀ ( _ : ( 2 ∣ ( a + b ) ) ) , ( ( Calculus.divDown ( a + b ) 2 ) ∈ S ) ) ) ) ) ) , ∀ ( A : ( ℤ → ℤ ) ) , ∀ ( _ : @Eq ( ℤ → ℤ ) A ( fun n => ( Set.ncard { S : ( Set ℤ ) | ( mediocre n S ) } ) ) ) , ( { n : ℤ | ( ( n > 0 ) ∧ ( ( ( ( A ( n + 2 ) ) - ( 2 * ( A ( n + 1 ) ) ) ) + ( A n ) ) = 1 ) ) } = PutnamBench.putnam_2009_b3_solution )
```

### `putnam_2009_b4` · `PutnamBench.putnam_2009_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( balanced : ( ( MvPolynomial ( Fin 2 ) ℝ ) → Prop ) ) , ∀ ( _ : ∀ ( P : ( MvPolynomial ( Fin 2 ) ℝ ) ) , ( balanced P ↔ ( ∀ r : ℝ , ∀ ( _ : ( r > 0 ) ) , ( ( ( intervalIntegral ( fun ( t : ℝ ) => ( P ( ![ ( r * ( Real.cos t ) ) , ( r * ( Real.sin t ) ) ] ) ) ) 0 ( 2 * Real.pi ) MeasureTheory.volume ) / ( ( 2 * Real.pi ) * r ) ) = 0 ) ) ) ) , ∀ ( V : ( _root_.Submodule ℝ ( MvPolynomial ( Fin 2 ) ℝ ) ) ) , ∀ ( _ : ( ∀ P : ( MvPolynomial ( Fin 2 ) ℝ ) , ( ( P ∈ V ) ↔ ( ( balanced P ) ∧ ( ( MvPolynomial.totalDegree P ) ≤ 2009 ) ) ) ) ) , ( ( Module.rank ℝ V ) = PutnamBench.putnam_2009_b4_solution )
```

### `putnam_2009_b5` · `PutnamBench.putnam_2009_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( DifferentiableOn ℝ f ( Set.Ioi ( 1 : ℝ ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ∀ ( _ : ( x > 1 ) ) , ( ( ( deriv ( f : ℝ → _ ) ) x ) = ( ( ( x ^ 2 ) - ( ( f x ) ^ 2 ) ) / ( ( x ^ 2 ) * ( ( ( f x ) ^ 2 ) + 1 ) ) ) ) ) ) , ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( f x ) : ℝ ) ) Filter.atTop Filter.atTop )
```

### `putnam_2009_b6` · `PutnamBench.putnam_2009_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ( ∃ a : ( ℕ → ℤ ) , ( ( ( a 0 ) = 0 ) ) ∧ ( ( ( ( a 2009 ) = n ) ) ∧ ( ∀ ( i : ( ↥ ( Calculus.numbersFrom 1 2009 ) ) ) , ( ( ∃ j k : ℕ , ( ( j < i ) ∧ ( ( a i ) = ( ( a j ) + ( 2 ^ k ) ) ) ) ) ) ∨ ( ( ∃ b c : ℕ , ( ( b < i ) ∧ ( c < i ) ∧ ( ( ( a b ) > 0 ) ∧ ( ( ( a c ) > 0 ) ∧ ( ( a i ) = ( ( a b ) % ( a c ) ) ) ) ) ) ) ) ) ) )
```

Grammar regression for Decade2000B: 5494/5494 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## Decade2010A

SHA-256 of the checked page: `df25a08cfb4051a7afdc69a887a94b5b8328ce6c6738547f635e5c44039e776d`
SHA-256 of the Lean files that declare its statements: `f8fbb2d77d9ab22434364283c40dfdbd05f3dcb3f1b03441a3e9ace37ec2f8aa`

### `putnam_2010_a1` · `PutnamBench.putnam_2010_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( kboxes : ( ℕ → Prop ) ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( _ : ( ∀ k : ℕ , ( ( ( kboxes k ) ) = ( ( ∃ boxes : ( ( ↥ ( Finset.Icc 1 n ) ) → ( Fin k ) ) , ( ∀ ( i j : ( Fin k ) ) , ( ( ∑ x ∈ ( Finset.filter ( fun s => ( ( boxes s ) = i ) ) Finset.univ ) , ( x : ℕ ) ) = ( ∑ x ∈ ( Finset.filter ( fun s => ( ( boxes s ) = j ) ) Finset.univ ) , ( x : ℕ ) ) ) ) ) ) ) ) ) , ( IsGreatest kboxes ( PutnamBench.putnam_2010_a1_solution n ) )
```

### `putnam_2010_a2` · `PutnamBench.putnam_2010_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { f : ( ℝ → ℝ ) | ( ( Differentiable ℝ f ) ∧ ( ∀ x : ℝ , ( ∀ n : ℤ , ∀ ( _ : ( n > 0 ) ) , ( ( ( deriv ( f : ℝ → _ ) ) x ) = ( ( ( f ( x + n ) ) - ( f x ) ) / n ) ) ) ) ) } = PutnamBench.putnam_2010_a2_solution )
```

### `putnam_2010_a3` · `PutnamBench.putnam_2010_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( h : ( ( ℝ × ℝ ) → ℝ ) ) , ∀ ( a b M : ℝ ) , ∀ ( _ : ( ContDiff ℝ 1 h ) ) , ∀ ( _ : ( ∀ x : ( ℝ × ℝ ) , ( ( h x ) = ( ( a * ( ( Calculus.derivAlong h ( 1 , 0 ) ) x ) ) + ( b * ( ( Calculus.derivAlong h ( 0 , 1 ) ) x ) ) ) ) ) ) , ∀ ( _ : ( ∀ x : ( ℝ × ℝ ) , ( ( abs ( h x ) ) ≤ M ) ) ) , ( h = 0 )
```

### `putnam_2010_a4` · `PutnamBench.putnam_2010_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ( ¬ ( Nat.Prime ( IRStatement.natSub ( ( ( 10 ^ ( 10 ^ ( 10 ^ n ) ) ) + ( 10 ^ ( 10 ^ n ) ) ) + ( 10 ^ n ) ) 1 ) ) )
```

### `putnam_2010_a5` · `PutnamBench.putnam_2010_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( G : Type _ ) [ _root_.Group G ] , ∀ ( i : ( G ↪ ( ( Fin 3 ) → ℝ ) ) ) , ∀ ( _ : ( ∀ ( a b : G ) , ( ( ( _root_.crossProduct ( i a ) ( i b ) ) = ( i ( a * b ) ) ) ∨ ( ( _root_.crossProduct ( i a ) ( i b ) ) = 0 ) ) ) ) , ∀ ( a b : G ) , ( ( _root_.crossProduct ( i a ) ( i b ) ) = 0 )
```

### `putnam_2010_a6` · `PutnamBench.putnam_2010_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ( _root_.StrictAntiOn f ( Set.Ici ( 0 : ℝ ) ) ) ∧ ( ( _root_.ContinuousOn f ( Set.Ici ( 0 : ℝ ) ) ) ∧ ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( f x ) : ℝ ) ) Filter.atTop ( nhds 0 ) ) ) ) ) , ( ¬ ( ∃ y : ℝ , ( Filter.Tendsto ( fun ( z : ℝ ) => ( Calculus.integralOver ( Set.Ico ( 0 : ℝ ) z ) ( fun x => ( ( ( f x ) - ( f ( x + 1 ) ) ) / ( f x ) ) ) ) ) Filter.atTop ( nhds y ) ) ) )
```

### `putnam_2011_a1` · `PutnamBench.putnam_2011_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( growing : ( ( List ( ( Fin 2 ) → ℤ ) ) → Prop ) ) , ∀ ( _ : ∀ ( P : ( List ( ( Fin 2 ) → ℤ ) ) ) , ( growing P ↔ ( ( ( List.length P ) ≥ 3 ) ∧ ( ( ( Calculus.entryOrZero P 0 ) = 0 ) ∧ ( ∃ l : ( ( Fin ( IRStatement.natSub ( List.length P ) 1 ) ) → ℕ ) , ( ( ∀ i : ( Fin ( IRStatement.natSub ( List.length P ) 1 ) ) , ( 0 < ( l i ) ) ) ∧ ( ( _root_.StrictMono l ) ∧ ( ∀ i : ( Fin ( IRStatement.natSub ( List.length P ) 1 ) ) , ( ( ∀ ( _ : ( ( ( i : ℕ ) % 4 ) = 0 ) ) , ( ( ( ( ( Calculus.entry P i ) 0 ) + ( l i ) ) = ( ( Calculus.entryOrZero P ( i + 1 ) ) 0 ) ) ∧ ( ( ( Calculus.entry P i ) 1 ) = ( ( Calculus.entryOrZero P ( i + 1 ) ) 1 ) ) ) ) ∧ ( ( ∀ ( _ : ( ( ( i : ℕ ) % 4 ) = 1 ) ) , ( ( ( ( Calculus.entry P i ) 0 ) = ( ( Calculus.entryOrZero P ( i + 1 ) ) 0 ) ) ∧ ( ( ( ( Calculus.entry P i ) 1 ) + ( l i ) ) = ( ( Calculus.entryOrZero P ( i + 1 ) ) 1 ) ) ) ) ∧ ( ( ∀ ( _ : ( ( ( i : ℕ ) % 4 ) = 2 ) ) , ( ( ( ( ( Calculus.entry P i ) 0 ) - ( l i ) ) = ( ( Calculus.entryOrZero P ( i + 1 ) ) 0 ) ) ∧ ( ( ( Calculus.entry P i ) 1 ) = ( ( Calculus.entryOrZero P ( i + 1 ) ) 1 ) ) ) ) ∧ ( ∀ ( _ : ( ( ( i : ℕ ) % 4 ) = 3 ) ) , ( ( ( ( Calculus.entry P i ) 0 ) = ( ( Calculus.entryOrZero P ( i + 1 ) ) 0 ) ) ∧ ( ( ( ( Calculus.entry P i ) 1 ) - ( l i ) ) = ( ( Calculus.entryOrZero P ( i + 1 ) ) 1 ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) , ( ( Set.encard { p : ( ( Fin 2 ) → ℤ ) | ( ( 0 ≤ ( p 0 ) ) ∧ ( ( p 0 ) ≤ 2011 ) ∧ ( ( 0 ≤ ( p 1 ) ) ∧ ( ( p 1 ) ≤ 2011 ) ∧ ( ¬ ( ∃ spiral : ( List ( ( Fin 2 ) → ℤ ) ) , ( ( growing spiral ) ∧ ( ( List.getLast! spiral ) = p ) ) ) ) ) ) } ) = PutnamBench.putnam_2011_a1_solution )
```

### `putnam_2011_a2` · `PutnamBench.putnam_2011_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( ( a n ) > 0 ) ∧ ( ( b n ) > 0 ) ) ) ) , ∀ ( _ : ( ( ( a 0 ) = 1 ) ∧ ( ( b 0 ) = 1 ) ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 1 ≤ n → ( ( b n ) = ( ( ( b ( IRStatement.natSub n 1 ) ) * ( a n ) ) - 2 ) ) ) ) , ∀ ( _ : ( ∃ B : ℝ , ( ∀ n : ℕ , ( ( abs ( b n ) ) ≤ B ) ) ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ∑ ( i : Fin n ) , ( 1 / ( ∏ ( j : Fin ( i + 1 ) ) , ( a j ) ) ) ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_2011_a2_solution ) )
```

### `putnam_2011_a3` · `PutnamBench.putnam_2011_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( Prod.snd PutnamBench.putnam_2011_a3_solution ) > 0 ) ∧ ( Filter.Tendsto ( fun ( r : ℝ ) => ( ( ( ( r ^ ( Prod.fst PutnamBench.putnam_2011_a3_solution ) ) * ( Calculus.integralOver ( Set.Ioo ( 0 : ℝ ) ( Real.pi / 2 ) ) ( fun x => ( ( x ^ r ) * ( Real.sin x ) ) ) ) ) / ( Calculus.integralOver ( Set.Ioo ( 0 : ℝ ) ( Real.pi / 2 ) ) ( fun x => ( ( x ^ r ) * ( Real.cos x ) ) ) ) ) : ℝ ) ) Filter.atTop ( nhds ( Prod.snd PutnamBench.putnam_2011_a3_solution ) ) ) )
```

### `putnam_2011_a4` · `PutnamBench.putnam_2011_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( nmat : ( ∀ ( n : ℕ ) , Prop ) ) , ∀ ( _ : ∀ ( n : ℕ ) , ( ( nmat n ) ↔ ( ∃ A : ( Matrix ( Fin n ) ( Fin n ) ℤ ) , ( ( ∀ r : ( Fin n ) , ( _root_.Even ( _root_.dotProduct ( A r ) ( A r ) ) ) ) ∧ ( _root_.Pairwise ( fun r1 => ( fun r2 => ( _root_.Odd ( _root_.dotProduct ( A r1 ) ( A r2 ) ) ) ) ) ) ) ) ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ( ( nmat n ) ↔ ( n ∈ PutnamBench.putnam_2011_a4_solution ) )
```

### `putnam_2011_a5` · `PutnamBench.putnam_2011_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( F : ( ( ( Fin 2 ) → ℝ ) → ℝ ) ) , ∀ ( g : ( ℝ → ℝ ) ) , ∀ ( vec : ( ℝ → ℝ → ( ( Fin 2 ) → ℝ ) ) ) , ∀ ( Fgrad : ( ( ( Fin 2 ) → ℝ ) → ( ( Fin 2 ) → ℝ ) ) ) , ∀ ( parallel : ( ∀ ( u v : ( ( Fin 2 ) → ℝ ) ) , Prop ) ) , ∀ ( _ : parallel = ( fun ( u v : ( ( Fin 2 ) → ℝ ) ) => ( ∃ c : ℝ , ( u = ( c • v ) ) ) ) ) , ∀ ( _ : ( ( ContDiff ℝ 2 F ) ∧ ( ContDiff ℝ 2 g ) ) ) , ∀ ( _ : ( ∀ uu : ( ( Fin 2 ) → ℝ ) , ( ∀ ( _ : ( ( uu 0 ) = ( uu 1 ) ) ) , ( ( F uu ) = 0 ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( ( g x ) > 0 ) ∧ ( ( ( x ^ 2 ) * ( g x ) ) ≤ 1 ) ) ) ) , ∀ ( _ : ( ∀ ( x y : ℝ ) , ( ( ( vec x y 0 ) = x ) ∧ ( ( vec x y 1 ) = y ) ) ) ) , ∀ ( _ : ( ∀ uv : ( ( Fin 2 ) → ℝ ) , ( ( ( Fgrad uv 0 ) = ( ( deriv ( ( fun x => ( F ( vec x ( uv 1 ) ) ) ) : ℝ → _ ) ) ( uv 0 ) ) ) ∧ ( ( Fgrad uv 1 ) = ( ( deriv ( ( fun y => ( F ( vec ( uv 0 ) y ) ) ) : ℝ → _ ) ) ( uv 1 ) ) ) ) ) ) , ∀ ( _ : ( ∀ uv : ( ( Fin 2 ) → ℝ ) , ( ( ( Fgrad uv ) = 0 ) ∨ ( parallel ( Fgrad uv ) ( vec ( g ( uv 0 ) ) ( - ( g ( uv 1 ) ) ) ) ) ) ) ) , depends_only% [ F , g , vec , Fgrad , parallel ] ( ∃ C : ℝ , ∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 2 ) ) , ∀ ( x : ( ( Fin ( n + 1 ) ) → ℝ ) ) , ( ( InfSet.sInf { Fxx : ℝ | ( ∃ i j : ( Fin ( n + 1 ) ) , ( ( i ≠ j ) ∧ ( Fxx = ( abs ( F ( vec ( x i ) ( x j ) ) ) ) ) ) ) } ) ≤ ( C / n ) ) )
```

### `putnam_2011_a6` · `PutnamBench.putnam_2011_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( G : Type _ ) [ _root_.CommGroup G ] [ Fintype G ] , ∀ ( n : ℕ ) , ∀ ( gset : ( Set G ) ) , ∀ ( k : ℕ ) , ∀ ( Prob : ( ℕ → ( G → ℝ ) ) ) , ∀ ( _ : @Eq ( ℕ → ( G → ℝ ) ) Prob ( fun m x => ( ( Set.ncard { f : ( ( Fin m ) → gset ) | ( ( ∏ ( i : Fin m ) , ( ( f i ) : G ) ) = x ) } ) / ( k ^ m ) ) ) ) , ∀ ( _ : ( n = ( Finset.card ( ir_named% Fintype.elems [α] G ) ) ) ) , ∀ ( _ : ( ( Set.encard gset ) = k ) ) , ∀ ( _ : ( k < n ) ) , ∀ ( _ : ( 1 ∈ gset ) ) , ∀ ( _ : ( ( Subgroup.closure gset ) = ⊤ ) ) , ( ∃ b : ℝ , ( ( ( 0 < b ) ∧ ( b < 1 ) ) ) ∧ ( ( ∃ C : ℝ , ( ( C > 0 ) ∧ ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( ( 1 / ( b ^ ( 2 * m ) ) ) * ( ∑ ( x : G ) , ( ( ( Prob m x ) - ( 1 / n ) ) ^ 2 ) ) ) : ℝ ) ) Filter.atTop ( nhds C ) ) ) ) ) )
```

### `putnam_2012_a1` · `PutnamBench.putnam_2012_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( d : ( ( Fin ( 11 + 1 ) ) → ℝ ) ) , ∀ ( _ : ( ∀ i : ( Fin ( 11 + 1 ) ) , ( ( 1 < ( d i ) ) ∧ ( ( d i ) < 12 ) ) ) ) , ( ∃ i j k : ( Fin ( 11 + 1 ) ) , ( ( i ≠ j ) ) ∧ ( ( ( i ≠ k ) ) ∧ ( ( ( j ≠ k ) ) ∧ ( ( ( ( d k ) ≥ ( d i ) ) ) ∧ ( ( ( ( d k ) ≥ ( d j ) ) ) ∧ ( ( ( ( ( d i ) ^ 2 ) + ( ( d j ) ^ 2 ) ) > ( ( d k ) ^ 2 ) ) ) ) ) ) ) )
```

### `putnam_2012_a2` · `PutnamBench.putnam_2012_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : Type _ ) [ _root_.CommSemigroup S ] , ∀ ( a b c : S ) , ∀ ( _ : ( ∀ ( x y : S ) , ( ∃ z : S , ( ( x * z ) = y ) ) ) ) , ∀ ( _ : ( ( a * c ) = ( b * c ) ) ) , ( a = b )
```

### `putnam_2012_a3` · `PutnamBench.putnam_2012_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Set ℝ ) ) , ∀ ( _ : @Eq ( Set ℝ ) S ( ( Set.Icc ( ( - 1 ) : ℝ ) 1 ) ) ) , ∀ ( fsat : ( ∀ ( f : ( ℝ → ℝ ) ) , Prop ) ) , ∀ ( _ : fsat = ( fun ( f : ( ℝ → ℝ ) ) => ( ( _root_.ContinuousOn f S ) ∧ ( ( ∀ x ∈ S , ( ( f x ) = ( ( ( 2 - ( x ^ 2 ) ) / 2 ) * ( f ( ( x ^ 2 ) / ( 2 - ( x ^ 2 ) ) ) ) ) ) ) ∧ ( ( ( f 0 ) = 1 ) ∧ ( ∃ y : ℝ , ( ( Function.leftLim ( fun x => ( ( f x ) / ( Real.sqrt ( 1 - x ) ) ) ) 1 ) = y ) ) ) ) ) ) ) , ( ( fsat PutnamBench.putnam_2012_a3_solution ) ) ∧ ( ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( fsat f ) ) , ∀ x ∈ S , ( ( f x ) = ( PutnamBench.putnam_2012_a3_solution x ) ) )
```

### `putnam_2012_a4` · `PutnamBench.putnam_2012_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( IsFiniteAP : ( ∀ ( s : ( Set ℤ ) ) , Prop ) ) , ∀ ( _ : ∀ ( s : ( Set ℤ ) ) , ( ( IsFiniteAP s ) ↔ ( ∃ n : ℕ , ∃ a : ℤ , ∃ d : ℤ , ( ( 0 < d ) ∧ ( s = { x : ℤ | ( ∃ i : ( Fin n ) , ( ( a + ( i * d ) ) = x ) ) } ) ) ) ) ) , ∀ ( q r : ℤ ) , ∀ ( A B : ( ( Fin 2 ) → ℝ ) ) , ∀ ( T S : ( Set ℤ ) ) , ∀ ( _ : ( q > 0 ) ) , ∀ ( _ : ( ( ( A 0 ) < ( A 1 ) ) ∧ ( ( B 0 ) < ( B 1 ) ) ) ) , ∀ ( _ : ( T = { x : ℤ | ( ∃ b m : ℤ , ( ( ( b : ℝ ) ∈ ( Set.Icc ( ( B 0 ) : ℝ ) ( B 1 ) ) ) ∧ ( x = ( b + ( m * q ) ) ) ) ) } ) ) , ∀ ( _ : ( S = { a : ℤ | ( ( ( a : ℝ ) ∈ ( Set.Icc ( ( A 0 ) : ℝ ) ( A 1 ) ) ) ∧ ( ( r * a ) ∈ T ) ) } ) ) , ∀ ( _ : ( ( ( ( A 1 ) - ( A 0 ) ) * ( ( B 1 ) - ( B 0 ) ) ) < q ) ) , ( IsFiniteAP { x ∈ S | ( ( x : ℝ ) ∈ ( Set.Icc ( ( A 0 ) : ℝ ) ( A 1 ) ) ) } )
```

### `putnam_2012_a5` · `PutnamBench.putnam_2012_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n p : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( _ : ( Nat.Prime p ) ) , ∀ ( F : Type _ ) [ _root_.Field F ] [ Fintype F ] , ∀ ( _ : ( ( Fintype.card F ) = p ) ) , ∀ ( G : ( ( Matrix ( Fin n ) ( Fin n ) F ) → ( ( Fin n ) → F ) → ( ( ( Fin n ) → F ) → ( Fin n ) → F ) ) ) , ∀ ( _ : ( ∀ M : ( Matrix ( Fin n ) ( Fin n ) F ) , ( ∀ ( v x : ( ( Fin n ) → F ) ) , ( ( G M v x ) = ( v + ( Matrix.mulVec M x ) ) ) ) ) ) , ( ( n , p ) ∈ PutnamBench.putnam_2012_a5_solution ) ↔ ( ( ∃ M : ( Matrix ( Fin n ) ( Fin n ) F ) , ∃ v : ( ( Fin n ) → F ) , ( ¬ ( ∃ ( i j : ( ↥ ( Finset.range ( p ^ n ) ) ) ) , ( ( i ≠ j ) ∧ ( ( Nat.iterate ( G M v ) ( i + 1 ) 0 ) = ( Nat.iterate ( G M v ) ( j + 1 ) 0 ) ) ) ) ) ) )
```

### `putnam_2012_a6` · `PutnamBench.putnam_2012_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ( ∀ ( f : ( ( ℝ × ℝ ) → ℝ ) ) , Prop ) ) , ∀ ( _ : ∀ ( f : ( ( ℝ × ℝ ) → ℝ ) ) , ( ( p f ) ↔ ( ( _root_.Continuous f ) ∧ ( ∀ ( x1 x2 y1 y2 : ℝ ) , ( ∀ ( _ : ( x2 > x1 ) ) , ∀ ( _ : ( y2 > y1 ) ) , ∀ ( _ : ( ( ( x2 - x1 ) * ( y2 - y1 ) ) = 1 ) ) , ( ( intervalIntegral ( fun ( x : ℝ ) => ( intervalIntegral ( fun ( y : ℝ ) => ( f ( x , y ) ) ) y1 y2 MeasureTheory.volume ) ) x1 x2 MeasureTheory.volume ) = 0 ) ) ) ) ) ) , ( ∀ ( f : ( ( ℝ × ℝ ) → ℝ ) ) , ∀ ( x y : ℝ ) , ∀ ( _ : ( p f ) ) , ( ( f ( x , y ) ) = 0 ) ) ↔ PutnamBench.putnam_2012_a6_solution
```

### `putnam_2013_a2` · `PutnamBench.putnam_2013_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : _ ) , ∀ ( _ : S = { n : ℤ | ( ( n > 0 ) ∧ ( ¬ ( ∃ m : ℤ , ( ( m ^ 2 ) = n ) ) ) ) } ) , ∀ ( P : ( ∀ ( n : ℤ ) ( a : ( List ℤ ) ) , Prop ) ) , ∀ ( _ : ∀ ( n : ℤ ) ( a : ( List ℤ ) ) , ( ( P n a ) ↔ ( ( ( List.length a ) > 0 ) ∧ ( ( n < ( Calculus.entryOrZero a 0 ) ) ∧ ( ( ∃ m : ℤ , ( ( m ^ 2 ) = ( n * ( List.prod a ) ) ) ) ∧ ( ∀ i : ( Fin ( IRStatement.natSub ( List.length a ) 1 ) ) , ( ( Calculus.entry a i ) < ( Calculus.entry a ( i + 1 ) ) ) ) ) ) ) ) ) , ∀ ( T : ( ℤ → ( Set ℤ ) ) ) , ∀ ( _ : @Eq ( ℤ → ( Set ℤ ) ) T ( fun n => { m : ℤ | ( ∃ a : ( List ℤ ) , ( ( P n a ) ∧ ( ( Calculus.entryOrZero a ( IRStatement.natSub ( List.length a ) 1 ) ) = m ) ) ) } ) ) , ∀ ( f : ( ℤ → ℤ ) ) , ∀ ( _ : ( ∀ n ∈ S , ( ( ∃ r ∈ ( T n ) , ( ( f n ) = r ) ) ∧ ( ∀ r ∈ ( T n ) , ( ( f n ) ≤ r ) ) ) ) ) , ( Set.InjOn f S )
```

### `putnam_2013_a3` · `PutnamBench.putnam_2013_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( a : ( ( ↥ ( Calculus.numbersFrom 0 n ) ) → ℝ ) ) , ∀ ( x : ℝ ) , ∀ ( _ : ( ( 0 < x ) ∧ ( x < 1 ) ) ) , ∀ ( _ : ( ( ∑ ( i : ↥ ( Set.Icc 0 n ) ) , ( ( a i ) / ( 1 - ( x ^ ( ( i : ℕ ) + 1 ) ) ) ) ) = 0 ) ) , ( ∃ y : ℝ , ( ( 0 < y ) ∧ ( y < 1 ) ∧ ( ( ∑ ( i : ↥ ( Set.Icc 0 n ) ) , ( ( a i ) * ( y ^ ( i : ℕ ) ) ) ) = 0 ) ) )
```

### `putnam_2013_a5` · `PutnamBench.putnam_2013_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m : ℕ ) , ∀ ( area2 : ( ( EuclideanSpace ℝ ( Fin 2 ) ) → ( EuclideanSpace ℝ ( Fin 2 ) ) → ( EuclideanSpace ℝ ( Fin 2 ) ) → ℝ ) ) , ∀ ( area3 : ( ( EuclideanSpace ℝ ( Fin 3 ) ) → ( EuclideanSpace ℝ ( Fin 3 ) ) → ( EuclideanSpace ℝ ( Fin 3 ) ) → ℝ ) ) , ∀ ( areadef2 areadef3 : ( ( ( Fin m ) → ( Fin m ) → ( Fin m ) → ℝ ) → Prop ) ) , ∀ ( _ : ( m ≥ 3 ) ) , ∀ ( _ : ( ∀ ( a b c : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ( ( area2 a b c ) = ( Calculus.area ( convexHull ℝ { a , b , c } ) ) ) ) ) , ∀ ( _ : ( ∀ ( a b c : ( EuclideanSpace ℝ ( Fin 3 ) ) ) , ( ( area3 a b c ) = ( ENNReal.toReal ( ( MeasureTheory.Measure.hausdorffMeasure 2 ) ( convexHull ℝ { a , b , c } ) ) ) ) ) ) , ∀ ( _ : ( ∀ a : ( ( Fin m ) → ( Fin m ) → ( Fin m ) → ℝ ) , ( ( areadef2 a ) ↔ ( ∀ A : ( ( Fin m ) → ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ( ( ∑ ( i : Fin m ) , ( ∑ ( j : Fin m ) , ( ∑ ( k : Fin m ) , ( if ir_h : ( ( i < j ) ∧ ( j < k ) ) then ( ( a i j k ) * ( area2 ( A i ) ( A j ) ( A k ) ) ) else 0 ) ) ) ) ≥ 0 ) ) ) ) ) , ∀ ( _ : ( ∀ a : ( ( Fin m ) → ( Fin m ) → ( Fin m ) → ℝ ) , ( ( areadef3 a ) ↔ ( ∀ A : ( ( Fin m ) → ( EuclideanSpace ℝ ( Fin 3 ) ) ) , ( ( ∑ ( i : Fin m ) , ( ∑ ( j : Fin m ) , ( ∑ ( k : Fin m ) , ( if ir_h : ( ( i < j ) ∧ ( j < k ) ) then ( ( a i j k ) * ( area3 ( A i ) ( A j ) ( A k ) ) ) else 0 ) ) ) ) ≥ 0 ) ) ) ) ) , ∀ ( a : ( ( Fin m ) → ( Fin m ) → ( Fin m ) → ℝ ) ) , ∀ ( _ : ( areadef2 a ) ) , ( areadef3 a )
```

### `putnam_2013_a6` · `PutnamBench.putnam_2013_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( w : ( ℤ → ℤ → ℤ ) ) , ∀ ( A : ( ( Finset ( ℤ × ℤ ) ) → ℤ ) ) , ∀ ( _ : ( ( ( w ( - 2 ) ( - 2 ) ) = ( - 1 ) ) ∧ ( ( ( w 2 ( - 2 ) ) = ( - 1 ) ) ∧ ( ( ( w ( - 2 ) 2 ) = ( - 1 ) ) ∧ ( ( w 2 2 ) = ( - 1 ) ) ) ) ) ) , ∀ ( _ : ( ( ( w ( - 1 ) ( - 2 ) ) = ( - 2 ) ) ∧ ( ( ( w 1 ( - 2 ) ) = ( - 2 ) ) ∧ ( ( ( w ( - 2 ) ( - 1 ) ) = ( - 2 ) ) ∧ ( ( ( w 2 ( - 1 ) ) = ( - 2 ) ) ∧ ( ( ( w ( - 2 ) 1 ) = ( - 2 ) ) ∧ ( ( ( w 2 1 ) = ( - 2 ) ) ∧ ( ( ( w ( - 1 ) 2 ) = ( - 2 ) ) ∧ ( ( w 1 2 ) = ( - 2 ) ) ) ) ) ) ) ) ) ) , ∀ ( _ : ( ( ( w 0 ( - 2 ) ) = 2 ) ∧ ( ( ( w ( - 2 ) 0 ) = 2 ) ∧ ( ( ( w 2 0 ) = 2 ) ∧ ( ( w 0 2 ) = 2 ) ) ) ) ) , ∀ ( _ : ( ( ( w ( - 1 ) ( - 1 ) ) = 4 ) ∧ ( ( ( w 1 ( - 1 ) ) = 4 ) ∧ ( ( ( w ( - 1 ) 1 ) = 4 ) ∧ ( ( w 1 1 ) = 4 ) ) ) ) ) , ∀ ( _ : ( ( ( w 0 ( - 1 ) ) = ( - 4 ) ) ∧ ( ( ( w ( - 1 ) 0 ) = ( - 4 ) ) ∧ ( ( ( w 1 0 ) = ( - 4 ) ) ∧ ( ( w 0 1 ) = ( - 4 ) ) ) ) ) ) , ∀ ( _ : ( ( w 0 0 ) = 12 ) ) , ∀ ( _ : ( ∀ ( a b : ℤ ) , ( ∀ ( _ : ( ( ( abs a ) > 2 ) ∨ ( ( abs b ) > 2 ) ) ) , ( ( w a b ) = 0 ) ) ) ) , ∀ ( _ : ( ∀ S : ( Finset ( ℤ × ℤ ) ) , ( ( A S ) = ( ∑ s ∈ S , ( ∑ s' ∈ S , ( w ( Prod.fst ( s - s' ) ) ( Prod.snd ( s - s' ) ) ) ) ) ) ) ) , ∀ ( S : ( Finset ( ℤ × ℤ ) ) ) , ∀ ( _ : ( Nonempty ( ↥ S ) ) ) , ( ( A S ) > 0 )
```

### `putnam_2014_a1` · `PutnamBench.putnam_2014_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ( ( 1 - x ) + ( x ^ 2 ) ) * ( Real.exp x ) ) ) ) ) , ∀ ( _ : ( ContDiff ℝ ⊤ f ) ) , ∀ ( c : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ k : ℕ , ( ( c k ) = ( _root_.taylorCoeffWithin f k ( Set.univ : Set ℝ ) 0 ) ) ) ) , ∀ ( k : ℕ ) , ∀ ( _ : ( ( c k ) ≠ 0 ) ) , ( ∃ q : ℚ , ( ( ( c k ) = q ) ) ∧ ( ( ( ( Rat.num q ) = 1 ) ∨ ( _root_.Prime ( Int.natAbs ( Rat.num q ) ) ) ) ) )
```

### `putnam_2014_a2` · `PutnamBench.putnam_2014_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( A : ( Matrix ( Fin n ) ( Fin n ) ℝ ) ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( _ : ( ∀ ( i j : ( Fin n ) ) , ( ( A i j ) = ( 1 / ( ( Min.min ( i + 1 ) ( j + 1 ) ) : ℝ ) ) ) ) ) , ( ( Matrix.det A ) = ( PutnamBench.putnam_2014_a2_solution n ) )
```

### `putnam_2014_a3` · `PutnamBench.putnam_2014_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( a 0 ) = ( 5 / 2 ) ) ) , ∀ ( _ : ( ∀ ( k : ℕ ) , 1 ≤ k → ( ( a k ) = ( ( ( a ( IRStatement.natSub k 1 ) ) ^ 2 ) - 2 ) ) ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ∏ k ∈ Finset.range n , ( 1 - ( 1 / ( a k ) ) ) ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_2014_a3_solution ) )
```

### `putnam_2014_a4` · `PutnamBench.putnam_2014_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( Xrandvar : ( ∀ ( X : ( ℕ → ℝ ) ) , Prop ) ) , ∀ ( _ : Xrandvar = ( fun ( X : ( ℕ → ℝ ) ) => ( ( ∀ n : ℕ , ( ( X n ) ∈ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) ∧ ( ( ∑' ( n : ℕ ) , ( ( X n ) : ℝ ) ) = 1 ) ) ) ) , ∀ ( E : ( ( ℕ → ℝ ) → ( ℕ → ℝ ) → ℝ ) ) , ∀ ( _ : @Eq ( ( ℕ → ℝ ) → ( ℕ → ℝ ) → ℝ ) E ( fun X f => ( ∑' ( n : ℕ ) , ( ( ( f n ) * ( X n ) ) : ℝ ) ) ) ) , ( ( InfSet.sInf { X0 : ℝ | ( ∃ X : ( ℕ → ℝ ) , ( ( Xrandvar X ) ∧ ( ( ( E X ( fun ( x : ℕ ) => x ) ) = 1 ) ∧ ( ( ( E X ( fun ( x : ℕ ) => ( x ^ 2 ) ) ) = 2 ) ∧ ( ( ( E X ( fun ( x : ℕ ) => ( x ^ 3 ) ) ) = 5 ) ∧ ( X0 = ( X 0 ) ) ) ) ) ) ) } ) = PutnamBench.putnam_2014_a4_solution )
```

### `putnam_2014_a5` · `PutnamBench.putnam_2014_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( ℕ → ( Polynomial ℂ ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( P n ) = ( ∑ i ∈ Finset.Icc 1 n , ( i * ( Polynomial.X ^ ( IRStatement.natSub i 1 ) ) ) ) ) ) ) , ∀ ( j k : ℕ ) , ∀ ( _ : ( ( j > 0 ) ∧ ( k > 0 ) ) ) , ∀ ( _ : ( j ≠ k ) ) , ( _root_.IsCoprime ( P j ) ( P k ) )
```

### `putnam_2014_a6` · `PutnamBench.putnam_2014_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( kex : ( ℕ → Prop ) ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( _ : ( ∀ ( k : ℕ ) , 1 ≤ k → ( ( ( kex k ) ) = ( ( ∃ M N : ( ( Fin k ) → ( Matrix ( Fin n ) ( Fin n ) ℝ ) ) , ( ∀ ( i j : ( Fin k ) ) , ( ( ∃ p : ( Fin n ) , ( ( ( ( M i ) * ( N j ) ) p p ) = 0 ) ) ↔ ( i ≠ j ) ) ) ) ) ) ) ) , ( ( ( ( PutnamBench.putnam_2014_a6_solution n ) ≥ 1 ) ∧ ( kex ( PutnamBench.putnam_2014_a6_solution n ) ) ) ) ∧ ( ∀ ( k : ℕ ) , ∀ ( _ : ( k ≥ 1 ) ) , ∀ ( _ : ( kex k ) ) , ( k ≤ ( PutnamBench.putnam_2014_a6_solution n ) ) )
```

### `putnam_2015_a1` · `PutnamBench.putnam_2015_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( hyperbola : _ ) , ∀ ( _ : hyperbola = { p : ( ( Fin 2 ) → ℝ ) | ( ( ( p 1 ) = ( 1 / ( p 0 ) ) ) ∧ ( ( p 0 ) > 0 ) ) } ) , ∀ ( A B P : ( ( Fin 2 ) → ℝ ) ) , ∀ ( chord : ( ( ( Fin 2 ) → ℝ ) → ( ( Fin 2 ) → ℝ ) → ( ℝ → ℝ ) ) ) , ∀ ( _ : ( ( A ∈ hyperbola ) ∧ ( B ∈ hyperbola ) ∧ ( ( A 0 ) < ( B 0 ) ) ) ) , ∀ ( _ : ( ( P ∈ hyperbola ) ∧ ( ( ( A 0 ) < ( P 0 ) ) ∧ ( ( P 0 ) < ( B 0 ) ) ∧ ( ∀ P' : ( ( Fin 2 ) → ℝ ) , ( ∀ ( _ : ( ( P' ∈ hyperbola ) ∧ ( ( ( A 0 ) < ( P' 0 ) ) ∧ ( ( P' 0 ) < ( B 0 ) ) ) ) ) , ( ( Calculus.vol ( convexHull ℝ { A , P' , B } ) ) ≤ ( Calculus.vol ( convexHull ℝ { A , P , B } ) ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ ( P1 P2 : ( ( Fin 2 ) → ℝ ) ) , ( ∀ ( _ : ( ( P1 0 ) ≠ ( P2 0 ) ) ) , ( ( chord P1 P2 ) = ( fun x => ( ( ( ( ( P2 1 ) - ( P1 1 ) ) / ( ( P2 0 ) - ( P1 0 ) ) ) * ( x - ( P1 0 ) ) ) + ( P1 1 ) ) ) ) ) ) ) , ( ( Calculus.integralOver ( Set.Ioo ( ( A 0 ) : ℝ ) ( P 0 ) ) ( fun x => ( ( chord A P x ) - ( 1 / x ) ) ) ) = ( Calculus.integralOver ( Set.Ioo ( ( P 0 ) : ℝ ) ( B 0 ) ) ( fun x => ( ( chord P B x ) - ( 1 / x ) ) ) ) )
```

### `putnam_2015_a2` · `PutnamBench.putnam_2015_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℤ ) ) , ∀ ( _ : ( ( ( a 0 ) = 1 ) ∧ ( ( a 1 ) = 2 ) ) ) , ∀ ( _ : ( ∀ ( n : ℕ ) , 2 ≤ n → ( ( a n ) = ( ( 4 * ( a ( IRStatement.natSub n 1 ) ) ) - ( a ( IRStatement.natSub n 2 ) ) ) ) ) ) , ( ( ( _root_.Odd PutnamBench.putnam_2015_a2_solution ) ) ∧ ( ( Nat.Prime PutnamBench.putnam_2015_a2_solution ) ) ∧ ( ( ( PutnamBench.putnam_2015_a2_solution : ℤ ) ∣ ( a 2015 ) ) ) )
```

### `putnam_2015_a3` · `PutnamBench.putnam_2015_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( Complex.log ( ∏ ( a : Fin 2015 ) , ( ∏ ( b : Fin 2015 ) , ( 1 + ( Complex.exp ( ( ( ( ( 2 * Real.pi ) * Complex.I ) * ( a + 1 ) ) * ( b + 1 ) ) / 2015 ) ) ) ) ) ) / ( Complex.log 2 ) ) = PutnamBench.putnam_2015_a3_solution )
```

### `putnam_2015_a4` · `PutnamBench.putnam_2015_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( ℝ → ( Set ℤ ) ) ) , ∀ ( f : ( ℝ → ℝ ) ) , ∀ ( p : ( ℝ → Prop ) ) , ∀ ( _ : ( S = ( fun ( x : ℝ ) => { n : ℤ | ( ( n > 0 ) ∧ ( _root_.Even ( Int.floor ( n * x ) ) ) ) } ) ) ) , ∀ ( _ : ( f = ( fun ( x : ℝ ) => ( ∑' ( n : ↥ ( S x ) ) , ( 1 / ( 2 ^ ( n : ℤ ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ l : ℝ , ( ( p l ) ↔ ( ∀ x ∈ ( Set.Ico ( 0 : ℝ ) 1 ) , ( ( f x ) ≥ l ) ) ) ) ) , ( IsGreatest p PutnamBench.putnam_2015_a4_solution )
```

### `putnam_2015_a5` · `PutnamBench.putnam_2015_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( q Nq : ℕ ) , ∀ ( _ : ( _root_.Odd q ) ) , ∀ ( _ : ( q > 0 ) ) , ∀ ( _ : ( Nq = ( Set.encard { a : ℕ | ( ( 0 < a ) ∧ ( ( ( a : ℝ ) < ( ( q / 4 ) : ℝ ) ) ∧ ( ( Nat.gcd a q ) = 1 ) ) ) } ) ) ) , ( _root_.Odd Nq ) ↔ ( ( ∃ p k : ℕ , ( ( q = ( p ^ k ) ) ) ∧ ( ( ( k > 0 ) ) ∧ ( ( ( Nat.Prime p ) ) ∧ ( ( ( ( p % 8 ) = 5 ) ∨ ( ( p % 8 ) = 7 ) ) ) ) ) ) )
```

### `putnam_2015_a6` · `PutnamBench.putnam_2015_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( A B M : ( Matrix ( Fin n ) ( Fin n ) ℝ ) ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( _ : ( ( A * M ) = ( M * B ) ) ) , ∀ ( _ : ( ( Matrix.charpoly A ) = ( Matrix.charpoly B ) ) ) , ∀ ( X : ( Matrix ( Fin n ) ( Fin n ) ℝ ) ) , ( ( Matrix.det ( A - ( M * X ) ) ) = ( Matrix.det ( B - ( X * M ) ) ) )
```

### `putnam_2016_a1` · `PutnamBench.putnam_2016_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { j : ℕ | ( ( 0 < j ) ∧ ( ∀ P : ( Polynomial ℤ ) , ( ∀ k : ℤ , ( 2016 ∣ ( Polynomial.eval k ( Nat.iterate Polynomial.derivative j P ) ) ) ) ) ) } PutnamBench.putnam_2016_a1_solution )
```

### `putnam_2016_a2` · `PutnamBench.putnam_2016_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( M : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n > 0 ) ) , ( IsGreatest { m : ℕ | ( ( 0 < m ) ∧ ( ( Nat.choose ( IRStatement.natSub m 1 ) n ) < ( Nat.choose m ( IRStatement.natSub n 1 ) ) ) ) } ( M n ) ) ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ( M n ) / n ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_2016_a2_solution ) )
```

### `putnam_2016_a3` · `PutnamBench.putnam_2016_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ∀ ( _ : ( x ≠ 0 ) ) , ( ( ( f x ) + ( f ( 1 - ( 1 / x ) ) ) ) = ( Real.arctan x ) ) ) ) , ( ( intervalIntegral ( fun ( x : ℝ ) => ( f x ) ) 0 1 MeasureTheory.volume ) = PutnamBench.putnam_2016_a3_solution )
```

### `putnam_2016_a5` · `PutnamBench.putnam_2016_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( G : Type _ ) [ _root_.Group G ] [ Fintype G ] , ∀ ( g h : G ) , ∀ ( _ : ( ( ( Subgroup.closure { g , h } ) = ⊤ ) ∧ ( ( ( Subgroup.closure ( { g } ) ) ≠ ⊤ ) ∧ ( ( Subgroup.closure ( { h } ) ) ≠ ⊤ ) ) ) ) , ∀ ( _ : ( _root_.Odd ( _root_.orderOf g ) ) ) , ∀ ( S : ( Set G ) ) , ∀ ( _ : @Eq ( Set G ) S ( { ( g * h ) , ( ( Inv.inv g ) * h ) , ( g * ( Inv.inv h ) ) , ( ( Inv.inv g ) * ( Inv.inv h ) ) } ) ) , ∀ ( x : G ) , ( ∃ mn : ( List G ) , ( ( 1 ≤ List.length mn ) ) ∧ ( ( ( ( List.length mn ) ≤ ( Fintype.card G ) ) ) ∧ ( ∀ ( i : ( Fin ( List.length mn ) ) ) , ( ( ( Calculus.entry mn i ) ∈ S ) ∧ ( x = ( List.prod mn ) ) ) ) ) )
```

### `putnam_2016_a6` · `PutnamBench.putnam_2016_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ( ∀ ( c : ℝ ) , Prop ) ) , ∀ ( _ : ∀ ( c : ℝ ) , ( ( p c ) ↔ ( ∀ P : ( Polynomial ℝ ) , ( ∀ ( _ : ( ( Polynomial.degree P ) = 3 ) ) , ∀ ( _ : ( ∃ x ∈ ( Set.Icc ( 0 : ℝ ) 1 ) , ( ( P x ) = 0 ) ) ) , ( ( intervalIntegral ( fun ( x : ℝ ) => ( abs ( P x ) ) ) 0 1 MeasureTheory.volume ) ≤ ( c * ( SupSet.sSup { y : ℝ | ( ∃ x ∈ ( Set.Icc ( 0 : ℝ ) 1 ) , ( y = ( abs ( P x ) ) ) ) } ) ) ) ) ) ) ) , ( IsLeast p PutnamBench.putnam_2016_a6_solution )
```

### `putnam_2017_a1` · `PutnamBench.putnam_2017_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( qualifying : ( ( Set ℤ ) → Prop ) ) , ∀ ( _ : ∀ ( S : ( Set ℤ ) ) , ( qualifying S ↔ ( ( ∀ n ∈ S , ( 0 < n ) ) ∧ ( ( 2 ∈ S ) ∧ ( ( ∀ n : ℤ , ∀ ( _ : ( n > 0 ) ) , ( ∀ ( _ : ( ( n ^ 2 ) ∈ S ) ) , ( n ∈ S ) ) ) ∧ ( ∀ n ∈ S , ( ( ( n + 5 ) ^ 2 ) ∈ S ) ) ) ) ) ) ) , ∀ ( S : ( Set ℤ ) ) , ∀ ( _ : ( IsLeast qualifying S ) ) , ( ( ( Compl.compl S ) ∩ { n : ℤ | ( 0 < n ) } ) = PutnamBench.putnam_2017_a1_solution )
```

### `putnam_2017_a2` · `PutnamBench.putnam_2017_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( Q : ( ℕ → ( _root_.RatFunc ℚ ) ) ) , ∀ ( _ : ( ( ( Q 0 ) = 1 ) ∧ ( ( Q 1 ) = ( RatFunc.coePolynomial Polynomial.X ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( Q ( n + 2 ) ) = ( ( ( ( Q ( n + 1 ) ) ^ 2 ) - 1 ) / ( Q n ) ) ) ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ( ∃ P : ( Polynomial ℤ ) , ( ( Q n ) = ( RatFunc.coePolynomial ( Polynomial.map ( Int.castRingHom ℚ ) P ) ) ) )
```

### `putnam_2017_a3` · `PutnamBench.putnam_2017_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ∀ ( f g : ( ℝ → ℝ ) ) , ∀ ( I : ( ℕ → ℝ ) ) , ∀ ( _ : ( a < b ) ) , ∀ ( _ : ( ( _root_.ContinuousOn f ( Set.Icc ( a : ℝ ) b ) ) ∧ ( _root_.ContinuousOn g ( Set.Icc ( a : ℝ ) b ) ) ) ) , ∀ ( _ : ( ( ( Set.image f ( Set.Icc ( a : ℝ ) b ) ) ⊆ ( Set.Ioi ( 0 : ℝ ) ) ) ∧ ( ( Set.image g ( Set.Icc ( a : ℝ ) b ) ) ⊆ ( Set.Ioi ( 0 : ℝ ) ) ) ) ) , ∀ ( _ : ( ( Calculus.integralOver ( Set.Ioo ( a : ℝ ) b ) ( fun x => ( f x ) ) ) = ( Calculus.integralOver ( Set.Ioo ( a : ℝ ) b ) ( fun x => ( g x ) ) ) ) ) , ∀ ( _ : ( ∃ x : ( ↥ ( Set.Icc ( a : ℝ ) b ) ) , ( ( f x ) ≠ ( g x ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n > 0 ) ) , ( ( I n ) = ( Calculus.integralOver ( Set.Ioo ( a : ℝ ) b ) ( fun x => ( ( ( f x ) ^ ( n + 1 ) ) / ( ( g x ) ^ n ) ) ) ) ) ) ) , ( ∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ( ( I ( n + 1 ) ) > ( I n ) ) ) ∧ ( ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( I m ) : ℝ ) ) Filter.atTop Filter.atTop ) )
```

### `putnam_2017_a4` · `PutnamBench.putnam_2017_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( N : ℕ ) , ∀ ( score : ( ( Fin ( 2 * N ) ) → ( Fin ( 10 + 1 ) ) ) ) , ∀ ( _ : ( ∀ k : ( Fin ( 10 + 1 ) ) , ( ∃ i : ( Fin ( 2 * N ) ) , ( ( score i ) = k ) ) ) ) , ∀ ( _ : ( ( ( ∑ ( i : Fin ( 2 * N ) ) , ( ( score i ) : ℝ ) ) / ( 2 * N ) ) = 7.4 ) ) , ( ∃ s : ( Finset ( Fin ( 2 * N ) ) ) , ( ( ( Finset.card s ) = N ) ∧ ( ( ( ( ∑ i ∈ s , ( ( score i ) : ℝ ) ) / N ) = 7.4 ) ∧ ( ( ( ∑ i ∈ ( Compl.compl s ) , ( ( score i ) : ℝ ) ) / N ) = 7.4 ) ) ) )
```

### `putnam_2018_a1` · `PutnamBench.putnam_2018_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℤ ) , ∀ ( _ : ( ( a > 0 ) ∧ ( b > 0 ) ) ) , ( ( ( ( ( 1 / a ) + ( 1 / b ) ) : ℚ ) = ( ( 3 / 2018 ) : ℚ ) ) ↔ ( ( a , b ) ∈ PutnamBench.putnam_2018_a1_solution ) )
```

### `putnam_2018_a2` · `PutnamBench.putnam_2018_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( S : ( ( Fin ( IRStatement.natSub ( 2 ^ n ) 1 ) ) → ( Set ℕ ) ) ) , ∀ ( M : ( Matrix ( Fin ( IRStatement.natSub ( 2 ^ n ) 1 ) ) ( Fin ( IRStatement.natSub ( 2 ^ n ) 1 ) ) ℝ ) ) , ∀ ( _ : ( n ≥ 1 ) ) , ∀ ( _ : ( Set.range S = ( ( Set.powerset ( Calculus.numbersFrom 1 n ) ) \ ( { ∅ } ) ) ) ) , ∀ ( _ : ( ∀ ( i j : ( Fin ( IRStatement.natSub ( 2 ^ n ) 1 ) ) ) , ( ( M i j ) = ( if ir_h : ( ( _root_.Eq ( ( S i ) ∩ ( S j ) ) ∅ ) = _root_.True ) then 0 else 1 ) ) ) ) , ( ( Matrix.det M ) = ( PutnamBench.putnam_2018_a2_solution n ) )
```

### `putnam_2018_a3` · `PutnamBench.putnam_2018_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsGreatest { r : ℝ | ( ∃ x : ( ( Fin ( 9 + 1 ) ) → ℝ ) , ∃ ( _ : ( ( ∑ ( i : Fin 10 ) , ( Real.cos ( x i ) ) ) = 0 ) ) , ( ( ∑ ( i : Fin 10 ) , ( Real.cos ( 3 * ( x i ) ) ) ) = r ) ) } PutnamBench.putnam_2018_a3_solution )
```

### `putnam_2018_a4` · `PutnamBench.putnam_2018_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m n : ℕ ) , ∀ ( a : ( ℕ → ℤ ) ) , ∀ ( G : Type _ ) [ _root_.Group G ] , ∀ ( g h : G ) , ∀ ( _ : ( ( m > 0 ) ∧ ( n > 0 ) ) ) , ∀ ( _ : ( ( Nat.gcd m n ) = 1 ) ) , ∀ ( _ : ( ∀ k : ( ↥ ( Calculus.numbersFrom 1 n ) ) , ( ( a k ) = ( ( Int.floor ( ( ( m : ℝ ) * k ) / n ) ) - ( Int.floor ( ( ( m : ℝ ) * ( k - 1 ) ) / n ) ) ) ) ) ) , ∀ ( _ : ( ( List.prod ( List.map ( fun k => ( g * ( h ^ ( a k ) ) ) ) ( List.Ico 1 ( n + 1 ) ) ) ) = 1 ) ) , ( ( g * h ) = ( h * g ) )
```

### `putnam_2018_a5` · `PutnamBench.putnam_2018_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ( f 0 ) = 0 ) ) , ∀ ( _ : ( ( f 1 ) = 1 ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) ≥ 0 ) ) ) , ∀ ( _ : ( ContDiff ℝ ⊤ f ) ) , ( ∃ n : ℕ , ( ( n > 0 ) ) ∧ ( ( ∃ x : ℝ , ( ( ( iteratedDeriv n ( f : ℝ → _ ) ) x ) < 0 ) ) ) )
```

### `putnam_2018_a6` · `PutnamBench.putnam_2018_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A B C D : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∀ ( PPprops : ( ∀ ( P1 P2 : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , Prop ) ) , ∀ ( _ : ∀ ( P1 P2 : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ( ( PPprops P1 P2 ) ↔ ( ( P1 ≠ P2 ) ∧ ( ∃ q : ℚ , ( ( ( Dist.dist P1 P2 ) ^ 2 ) = q ) ) ) ) ) , ∀ ( _ : ( ( ¬ ( Collinear ℝ { A , B , C } ) ) ∧ ( ( ¬ ( Collinear ℝ { A , B , D } ) ) ∧ ( ( ¬ ( Collinear ℝ { A , C , D } ) ) ∧ ( ¬ ( Collinear ℝ { B , C , D } ) ) ) ) ) ) , ∀ ( _ : ( ( PPprops A B ) ∧ ( ( PPprops A C ) ∧ ( ( PPprops A D ) ∧ ( ( PPprops B C ) ∧ ( ( PPprops B D ) ∧ ( PPprops C D ) ) ) ) ) ) ) , ( ∃ q : ℚ , ( ( ENNReal.toReal ( ( Calculus.vol ( convexHull ℝ { A , B , C } ) ) / ( Calculus.vol ( convexHull ℝ { A , B , D } ) ) ) ) = q ) )
```

### `putnam_2019_a1` · `PutnamBench.putnam_2019_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { n : ℤ | ( ∃ A B C : ℤ , ( ( A ≥ 0 ) ∧ ( B ≥ 0 ) ∧ ( C ≥ 0 ) ∧ ( ( ( ( ( A ^ 3 ) + ( B ^ 3 ) ) + ( C ^ 3 ) ) - ( ( ( 3 * A ) * B ) * C ) ) = n ) ) ) } = PutnamBench.putnam_2019_a1_solution )
```

### `putnam_2019_a3` · `PutnamBench.putnam_2019_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( v : ( ∀ ( b : ( Polynomial ℂ ) ) , Prop ) ) , ∀ ( _ : v = ( fun ( b : ( Polynomial ℂ ) ) => ( ( ( Polynomial.degree b ) = 2019 ) ∧ ( ( 1 ≤ ( Complex.re ( Polynomial.coeff b 0 ) ) ) ∧ ( ( ( Complex.re ( Polynomial.coeff b 2019 ) ) ≤ 2019 ) ∧ ( ( ∀ i : ( Fin ( 2019 + 1 ) ) , ( ( Complex.im ( Polynomial.coeff b i ) ) = 0 ) ) ∧ ( ∀ i : ( Fin ( 2018 + 1 ) ) , ( ( Complex.re ( Polynomial.coeff b i ) ) < ( Complex.re ( Polynomial.coeff b ( i + 1 ) ) ) ) ) ) ) ) ) ) ) , ∀ ( «μ» : ( ( Polynomial ℂ ) → ℝ ) ) , ∀ ( _ : @Eq ( ( Polynomial ℂ ) → ℝ ) «μ» ( fun b => ( ( Multiset.sum ( Multiset.map ( fun «ω» => ( Norm.norm «ω» ) ) ( Polynomial.roots b ) ) ) / 2019 ) ) ) , ( IsGreatest { M : ℝ | ( ∀ b : ( Polynomial ℂ ) , ( ∀ ( _ : ( v b ) ) , ( ( «μ» b ) ≥ M ) ) ) } PutnamBench.putnam_2019_a3_solution )
```

### `putnam_2019_a4` · `PutnamBench.putnam_2019_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( ∀ ( f : ( ( EuclideanSpace ℝ ( Fin 3 ) ) → ℝ ) ) , Prop ) ) , ∀ ( _ : ∀ ( f : ( ( EuclideanSpace ℝ ( Fin 3 ) ) → ℝ ) ) , ( ( P f ) ↔ ( ∀ C : ( EuclideanSpace ℝ ( Fin 3 ) ) , ( ( MeasureTheory.integral ( MeasureTheory.Measure.restrict ( MeasureTheory.Measure.hausdorffMeasure 2 ) ( Metric.sphere C 1 ) ) ( fun x => ( f x ) ) ) = 0 ) ) ) ) , ( ∀ ( f : ( ( EuclideanSpace ℝ ( Fin 3 ) ) → ℝ ) ) , ∀ ( _ : ( _root_.Continuous f ) ) , ∀ ( _ : ( P f ) ) , ( f = 0 ) ) ↔ PutnamBench.putnam_2019_a4_solution
```

### `putnam_2019_a5` · `PutnamBench.putnam_2019_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ℕ ) , ∀ ( q : ( Polynomial ( ZMod p ) ) ) , ∀ ( a : ( ℕ → ( ZMod p ) ) ) , ∀ ( npoly : ( ℕ → ( Polynomial ( ZMod p ) ) ) ) , ∀ ( _ : ( _root_.Odd p ) ) , ∀ ( _ : ( Nat.Prime p ) ) , ∀ ( _ : ( ∀ k : ℕ , ( ( Polynomial.coeff q k ) = ( a k ) ) ) ) , ∀ ( _ : ( ( ( a 0 ) = 0 ) ∧ ( ∀ k : ℕ , ∀ ( _ : ( k > ( IRStatement.natSub p 1 ) ) ) , ( ( a k ) = 0 ) ) ) ) , ∀ ( _ : ( ∀ k : ( ↥ ( Calculus.numbersFrom 1 ( IRStatement.natSub p 1 ) ) ) , ( ( a k ) = ( ( ( k : ℕ ) ^ ( IRStatement.natDiv ( IRStatement.natSub p 1 ) 2 ) ) % p ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( npoly n ) = ( ( Polynomial.X - 1 ) ^ n ) ) ) ) , ( IsGreatest { n : ℕ | ( ( npoly n ) ∣ q ) } ( PutnamBench.putnam_2019_a5_solution p ) )
```

### `putnam_2019_a6` · `PutnamBench.putnam_2019_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( g : ( ℝ → ℝ ) ) , ∀ ( r : ℝ ) , ∀ ( _ : ( _root_.ContinuousOn g ( Set.Icc ( 0 : ℝ ) 1 ) ) ) , ∀ ( _ : ( ( ContDiffOn ℝ 1 g ( Set.Ioo 0 1 ) ) ∧ ( DifferentiableOn ℝ ( deriv ( g : ℝ → _ ) ) ( Set.Ioo 0 1 ) ) ) ) , ∀ ( _ : ( r > 1 ) ) , ∀ ( _ : ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( ( g x ) / ( x ^ r ) ) : ℝ ) ) ( nhdsWithin 0 { x : ℝ | x > 0 } ) ( nhds 0 ) ) ) , ( ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( ( deriv ( g : ℝ → _ ) ) x ) : ℝ ) ) ( nhdsWithin 0 { x : ℝ | x > 0 } ) ( nhds 0 ) ) ∨ ( Filter.Tendsto ( fun x => ( SupSet.sSup { w : ( _root_.WithTop ℝ ) | ( ∃ x' ∈ ( Set.Ioc ( 0 : ℝ ) x ) , ( ( WithTop.some ( ( x' ^ r ) * ( abs ( ( iteratedDeriv 2 ( g : ℝ → _ ) ) x' ) ) ) ) = w ) ) } ) ) ( _root_.nhdsWithin 0 ( Set.Ioi ( 0 : ℝ ) ) ) Filter.atTop ) )
```

Grammar regression for Decade2010A: 5395/5395 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## Decade2010B

SHA-256 of the checked page: `eade9a0c4eabe7a8f00b5c313b91772e9c10c2488143c9569e888747278d3d01`
SHA-256 of the Lean files that declare its statements: `cfd2e9230d10050891a56b9a2ac4d4493f73e853b5d1d9b2e3dfadc3c00d9cdb`

### `putnam_2010_b1` · `PutnamBench.putnam_2010_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∃ a : ( ℕ → ℝ ) , ∀ ( m : ℕ ) , ∀ ( _ : ( m > 0 ) ) , ( ( ∑' ( i : ℕ ) , ( ( ( a i ) ^ m ) : ℝ ) ) = m ) ) ) ↔ PutnamBench.putnam_2010_b1_solution
```

### `putnam_2010_b2` · `PutnamBench.putnam_2010_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( ABCintcoords ABCintdists ABCall : ( ( EuclideanSpace ℝ ( Fin 2 ) ) → ( EuclideanSpace ℝ ( Fin 2 ) ) → ( EuclideanSpace ℝ ( Fin 2 ) ) → Prop ) ) , ∀ ( _ : ( ∀ ( A B C : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ( ( ABCintcoords A B C ) ↔ ( ∀ i : ( Fin 2 ) , ( ( ( A i ) = ( _root_.round ( A i ) ) ) ∧ ( ( ( B i ) = ( _root_.round ( B i ) ) ) ∧ ( ( C i ) = ( _root_.round ( C i ) ) ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ ( A B C : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ( ( ABCintdists A B C ) ↔ ( ( ( Dist.dist A B ) = ( _root_.round ( Dist.dist A B ) ) ) ∧ ( ( ( Dist.dist A C ) = ( _root_.round ( Dist.dist A C ) ) ) ∧ ( ( Dist.dist B C ) = ( _root_.round ( Dist.dist B C ) ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ ( A B C : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ( ( ABCall A B C ) ↔ ( ( ¬ ( Collinear ℝ { A , B , C } ) ) ∧ ( ( ABCintcoords A B C ) ∧ ( ABCintdists A B C ) ) ) ) ) ) , ( IsLeast { y : ℝ | ( ∃ A B C : ( EuclideanSpace ℝ ( Fin 2 ) ) , ( ( ABCall A B C ) ∧ ( y = ( Dist.dist A B ) ) ) ) } PutnamBench.putnam_2010_b2_solution )
```

### `putnam_2010_b3` · `PutnamBench.putnam_2010_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( trans : ( ∀ ( P : ( ℕ → ( ( Fin ( 2009 + 1 ) ) → ℕ ) ) ) ( T : ℕ ) , Prop ) ) , ∀ ( _ : ∀ ( P : ( ℕ → ( ( Fin ( 2009 + 1 ) ) → ℕ ) ) ) ( T : ℕ ) , ( ( trans P T ) ↔ ( ∀ ( t : ℕ ) , t < T → ( ∃ i j : ( Fin ( 2009 + 1 ) ) , ( ( i ≠ j ) ∧ ( ( ( P t i ) ≥ ( i + 1 ) ) ∧ ( ( ( P ( t + 1 ) i ) = ( IRStatement.natSub ( P t i ) ( i + 1 ) ) ) ∧ ( ( ( P ( t + 1 ) j ) = ( ( P t j ) + ( i + 1 ) ) ) ∧ ( ∀ k : ( Fin ( 2009 + 1 ) ) , ∀ ( _ : ( k ≠ i ) ) , ∀ ( _ : ( k ≠ j ) ) , ( ( P ( t + 1 ) k ) = ( P t k ) ) ) ) ) ) ) ) ) ) ) , ( ∀ ( B : ( ( Fin ( 2009 + 1 ) ) → ℕ ) ) , ∀ ( _ : ( ( ∑ ( i : Fin 2010 ) , ( B i ) ) = ( 2010 * n ) ) ) , ( ∃ P : ( ℕ → ( ( Fin ( 2009 + 1 ) ) → ℕ ) ) , ∃ T : ℕ , ( ( ( P 0 ) = B ) ) ∧ ( ( ( trans P T ) ) ∧ ( ( ∀ i : ( Fin ( 2009 + 1 ) ) , ( ( P T i ) = n ) ) ) ) ) ) ↔ ( n ∈ PutnamBench.putnam_2010_b3_solution )
```

### `putnam_2010_b4` · `PutnamBench.putnam_2010_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p q : ( Polynomial ℝ ) ) , ( ∀ ( x : ℝ ) , ( ( ( ( p x ) * ( q ( x + 1 ) ) ) - ( ( p ( x + 1 ) ) * ( q x ) ) ) = 1 ) ) ↔ ( ( p , q ) ∈ PutnamBench.putnam_2010_b4_solution )
```

### `putnam_2010_b5` · `PutnamBench.putnam_2010_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∃ f : ( ℝ → ℝ ) , ( ( _root_.StrictMono f ) ) ∧ ( ( ( Differentiable ℝ f ) ) ∧ ( ( ∀ x : ℝ , ( ( ( deriv ( f : ℝ → _ ) ) x ) = ( f ( f x ) ) ) ) ) ) ) ) ↔ PutnamBench.putnam_2010_b5_solution
```

### `putnam_2010_b6` · `PutnamBench.putnam_2010_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 1 ) ) , ∀ ( A : ( Matrix ( Fin n ) ( Fin n ) ℝ ) ) , ∀ ( Apow : ( ℕ → ( Matrix ( Fin n ) ( Fin n ) ℝ ) ) ) , ∀ ( _ : ( ∀ k : ℕ , ∀ ( _ : ( k > 0 ) ) , ( ( Apow k ) = ( fun i => ( fun j => ( ( A i j ) ^ k ) ) ) ) ) ) , ∀ ( _ : ( ∀ ( k : ℕ ) , ( ( 1 ≤ k ) ∧ ( k ≤ ( n + 1 ) ) ) → ( ( A ^ k ) = ( Apow k ) ) ) ) , ∀ ( k : ℕ ) , ∀ ( _ : ( k ≥ 1 ) ) , ( ( A ^ k ) = ( Apow k ) )
```

### `putnam_2011_b1` · `PutnamBench.putnam_2011_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( h k : ℤ ) , ∀ ( _ : ( ( h > 0 ) ∧ ( k > 0 ) ) ) , ∀ ( ε : ℝ ) , ∀ ( _ : ( ε > 0 ) ) , ( ∃ m n : ℤ , ( ( m > 0 ) ∧ ( n > 0 ) ∧ ( ( ε < ( abs ( ( h * ( Real.sqrt m ) ) - ( k * ( Real.sqrt n ) ) ) ) ) ∧ ( ( abs ( ( h * ( Real.sqrt m ) ) - ( k * ( Real.sqrt n ) ) ) ) < ( 2 * ε ) ) ) ) )
```

### `putnam_2011_b2` · `PutnamBench.putnam_2011_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Set ( ( Fin 3 ) → ℕ ) ) ) , ∀ ( t : ℕ ) , ∀ ( _ : ( S = { s : ( ( Fin 3 ) → ℕ ) | ( ( Nat.Prime ( s 0 ) ) ∧ ( ( Nat.Prime ( s 1 ) ) ∧ ( ( Nat.Prime ( s 2 ) ) ∧ ( ∃ x : ℚ , ( ( ( ( ( s 0 ) * ( x ^ 2 ) ) + ( ( s 1 ) * x ) ) + ( s 2 ) ) = 0 ) ) ) ) ) } ) ) , ( ( ( Nat.Prime t ) ∧ ( ( Set.encard { s ∈ S | ( ∃ i : ( Fin 3 ) , ( ( s i ) = t ) ) } ) ≥ 7 ) ) ) ↔ ( t ∈ PutnamBench.putnam_2011_b2_solution )
```

### `putnam_2011_b3` · `PutnamBench.putnam_2011_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∀ ( f g : ( ℝ → ℝ ) ) , ∀ ( _ : ( ( g 0 ) ≠ 0 ) ) , ∀ ( _ : ( _root_.ContinuousAt g 0 ) ) , ∀ ( _ : ( DifferentiableAt ℝ ( fun x => ( ( f x ) * ( g x ) ) ) 0 ) ) , ∀ ( _ : ( DifferentiableAt ℝ ( fun x => ( ( f x ) / ( g x ) ) ) 0 ) ) , ( DifferentiableAt ℝ f 0 ) ) ↔ PutnamBench.putnam_2011_b3_solution
```

### `putnam_2011_b4` · `PutnamBench.putnam_2011_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( games : ( ( Fin ( 2010 + 1 ) ) → ( Fin ( 2010 + 1 ) ) → Bool ) ) , ∀ ( T W : ( Matrix ( Fin 2011 ) ( Fin 2011 ) ℂ ) ) , ∀ ( _ : ( T = ( fun ( p1 p2 : ( Fin ( 2010 + 1 ) ) ) => ( ( Set.ncard { g : ( Fin ( 2010 + 1 ) ) | ( ( games g p1 ) = ( games g p2 ) ) } ) : ℂ ) ) ) ) , ∀ ( _ : ( W = ( fun ( p1 p2 : ( Fin ( 2010 + 1 ) ) ) => ( ( ( Set.ncard { g : ( Fin ( 2010 + 1 ) ) | ( ( ( games g p1 ) = Bool.true ) ∧ ( ( Bool.not ( games g p2 ) ) = Bool.true ) ) } ) : ℂ ) - ( Set.ncard { g : ( Fin ( 2010 + 1 ) ) | ( ( ( Bool.not ( games g p1 ) ) = Bool.true ) ∧ ( ( games g p2 ) = Bool.true ) ) } ) ) ) ) ) , ( ∃ n : ℕ , ( ( ( Matrix.det ( T + ( Complex.I • W ) ) ) = n ) ∧ ( ( 2 ^ 2010 ) ∣ n ) ) )
```

### `putnam_2011_b5` · `PutnamBench.putnam_2011_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∃ A : ℝ , ( ∀ n : ℕ , ( ( Calculus.integralAll ( fun ( x : ℝ ) => ( ( ∑ ( i : ↥ ( Finset.range n ) ) , ( 1 / ( 1 + ( ( x - ( a i ) ) ^ 2 ) ) ) ) ^ 2 ) ) ) ≤ ( A * n ) ) ) ) ) , ( ∃ B : ℝ , ( ( B > 0 ) ) ∧ ( ( ∀ n : ℕ , ( ( ∑' ( i : ↥ ( Finset.range n ) ) , ( ∑' ( j : ↥ ( Finset.range n ) ) , ( 1 + ( ( ( a i ) - ( a j ) ) ^ 2 ) ) ) ) ≥ ( B * ( n ^ 3 ) ) ) ) ) )
```

### `putnam_2011_b6` · `PutnamBench.putnam_2011_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ℕ ) , ∀ ( _ : ( ( _root_.Odd p ) ∧ ( Nat.Prime p ) ) ) , ( ( Finset.card ( Finset.filter ( fun n => ( ¬ ( p ∣ ( ∑ ( k : ↥ ( Finset.range p ) ) , ( ( Nat.factorial k ) * ( n ^ ( k : ℕ ) ) ) ) ) ) ) ( Finset.range p ) ) ) ≥ ( IRStatement.natDiv ( p + 1 ) 2 ) )
```

### `putnam_2012_b1` · `PutnamBench.putnam_2012_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Set ( ( ↥ ( Set.Ici ( 0 : ℝ ) ) ) → ℝ ) ) ) , ∀ ( _ : ( ∀ f ∈ S , ( ∀ x : ( ↥ ( Set.Ici ( 0 : ℝ ) ) ) , ( ( f x ) ∈ ( Set.Ici ( 0 : ℝ ) ) ) ) ) ) , ∀ ( f₁ : ( ( ↥ ( Set.Ici ( 0 : ℝ ) ) ) → ℝ ) ) , ∀ ( _ : @Eq ( ( ↥ ( Set.Ici ( 0 : ℝ ) ) ) → ℝ ) f₁ ( fun x => ( ( Real.exp x ) - 1 ) ) ) , ∀ ( f₂ : ( ( ↥ ( Set.Ici ( 0 : ℝ ) ) ) → ℝ ) ) , ∀ ( _ : @Eq ( ( ↥ ( Set.Ici ( 0 : ℝ ) ) ) → ℝ ) f₂ ( fun x => ( Real.log ( x + 1 ) ) ) ) , ∀ ( _ : ( f₁ ∈ S ) ) , ∀ ( _ : ( f₂ ∈ S ) ) , ∀ ( _ : ( ∀ f ∈ S , ∀ g ∈ S , ( ( fun x => ( ( f x ) + ( g x ) ) ) ∈ S ) ) ) , ∀ ( _ : ( ∀ f ∈ S , ∀ g ∈ S , ( ∀ gnneg : ( ( ↥ ( Set.Ici ( 0 : ℝ ) ) ) → ( ↥ ( Set.Ici ( 0 : ℝ ) ) ) ) , ( ∀ ( _ : ( ∀ x : ( ↥ ( Set.Ici ( 0 : ℝ ) ) ) , ( ( g x ) = ( gnneg x ) ) ) ) , ( ( fun x => ( f ( gnneg x ) ) ) ∈ S ) ) ) ) ) , ∀ ( _ : ( ∀ f ∈ S , ∀ g ∈ S , ( ∀ ( _ : ( ∀ x : ( ↥ ( Set.Ici ( 0 : ℝ ) ) ) , ( ( f x ) ≥ ( g x ) ) ) ) , ( ( fun x => ( ( f x ) - ( g x ) ) ) ∈ S ) ) ) ) , ∀ f ∈ S , ∀ g ∈ S , ( ( fun x => ( ( f x ) * ( g x ) ) ) ∈ S )
```

### `putnam_2012_b3` · `PutnamBench.putnam_2012_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( nmatchupsgames nmatchupsall : ( ( n : ℕ ) → ( ( ( Fin ( IRStatement.natSub ( 2 * n ) 1 ) ) → ( Fin ( 2 * n ) ) → ( Fin ( 2 * n ) ) ) → Prop ) ) ) , ∀ ( nmatchupswins nmatchupswinschoices : ( ( n : ℕ ) → ( ( ( Fin ( IRStatement.natSub ( 2 * n ) 1 ) ) → ( Fin ( 2 * n ) ) → ( Fin ( 2 * n ) ) ) → ( ( Fin ( IRStatement.natSub ( 2 * n ) 1 ) ) → ( Fin ( 2 * n ) ) → Bool ) → Prop ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ∀ matchups : ( ( Fin ( IRStatement.natSub ( 2 * n ) 1 ) ) → ( Fin ( 2 * n ) ) → ( Fin ( 2 * n ) ) ) , ( ( nmatchupsall n matchups ) ↔ ( ∀ ( t1 t2 : ( Fin ( 2 * n ) ) ) , ( ∀ ( _ : ( t1 ≠ t2 ) ) , ( ∃ d : ( Fin ( IRStatement.natSub ( 2 * n ) 1 ) ) , ( ( matchups d t1 ) = t2 ) ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ∀ matchups : ( ( Fin ( IRStatement.natSub ( 2 * n ) 1 ) ) → ( Fin ( 2 * n ) ) → ( Fin ( 2 * n ) ) ) , ( ( nmatchupsgames n matchups ) ↔ ( ∀ d : ( Fin ( IRStatement.natSub ( 2 * n ) 1 ) ) , ( ∀ t : ( Fin ( 2 * n ) ) , ( ( ( matchups d t ) ≠ t ) ∧ ( ( matchups d ( matchups d t ) ) = t ) ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ∀ matchups : ( ( Fin ( IRStatement.natSub ( 2 * n ) 1 ) ) → ( Fin ( 2 * n ) ) → ( Fin ( 2 * n ) ) ) , ( ∀ wins : ( ( Fin ( IRStatement.natSub ( 2 * n ) 1 ) ) → ( Fin ( 2 * n ) ) → Bool ) , ( ( nmatchupswins n matchups wins ) ↔ ( ∀ d : ( Fin ( IRStatement.natSub ( 2 * n ) 1 ) ) , ( ∀ t : ( Fin ( 2 * n ) ) , ( ( wins d t ) = ( Bool.not ( wins d ( matchups d t ) ) ) ) ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ∀ matchups : ( ( Fin ( IRStatement.natSub ( 2 * n ) 1 ) ) → ( Fin ( 2 * n ) ) → ( Fin ( 2 * n ) ) ) , ( ∀ wins : ( ( Fin ( IRStatement.natSub ( 2 * n ) 1 ) ) → ( Fin ( 2 * n ) ) → Bool ) , ( ( nmatchupswinschoices n matchups wins ) ↔ ( ∃ choices : ( ( Fin ( IRStatement.natSub ( 2 * n ) 1 ) ) → ( Fin ( 2 * n ) ) ) , ( ( ∀ d : ( Fin ( IRStatement.natSub ( 2 * n ) 1 ) ) , ( ( wins d ( choices d ) ) = Bool.true ) ) ∧ ( Function.Injective choices ) ) ) ) ) ) ) ) , ( ∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 1 ) ) , ∀ ( matchups : ( ( Fin ( IRStatement.natSub ( 2 * n ) 1 ) ) → ( Fin ( 2 * n ) ) → ( Fin ( 2 * n ) ) ) ) , ∀ ( wins : ( ( Fin ( IRStatement.natSub ( 2 * n ) 1 ) ) → ( Fin ( 2 * n ) ) → Bool ) ) , ∀ ( _ : ( ( nmatchupsgames n matchups ) ∧ ( ( nmatchupsall n matchups ) ∧ ( nmatchupswins n matchups wins ) ) ) ) , ( nmatchupswinschoices n matchups wins ) ) ↔ PutnamBench.putnam_2012_b3_solution
```

### `putnam_2012_b4` · `PutnamBench.putnam_2012_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( a 0 ) = 1 ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( a ( n + 1 ) ) = ( ( a n ) + ( Real.exp ( - ( a n ) ) ) ) ) ) ) , ( ( ∃ L : ℝ , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ( a n ) - ( Real.log n ) ) : ℝ ) ) Filter.atTop ( nhds L ) ) ) ) ↔ PutnamBench.putnam_2012_b4_solution
```

### `putnam_2012_b5` · `PutnamBench.putnam_2012_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( g₁ g₂ : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( ( g₁ x ) ≥ 1 ) ∧ ( ( g₂ x ) ≥ 1 ) ) ) ) , ∀ ( _ : ( ∃ B1 B2 : ℝ , ( ∀ x : ℝ , ( ( ( g₁ x ) ≤ B1 ) ∧ ( ( g₂ x ) ≤ B2 ) ) ) ) ) , depends_only% [ g₁ , g₂ ] ( ∃ h₁ h₂ : ( ℝ → ℝ ) , ∀ ( x : ℝ ) , ( ( SupSet.sSup { r : ℝ | ( ∃ s : ℝ , ( ( ( ( g₁ s ) ^ x ) * ( g₂ s ) ) = r ) ) } ) = ( SupSet.sSup { r : ℝ | ( ∃ t : ℝ , ( ( ( x * ( h₁ t ) ) + ( h₂ t ) ) = r ) ) } ) ) )
```

### `putnam_2012_b6` · `PutnamBench.putnam_2012_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ℕ ) , ∀ ( _ : ( _root_.Odd p ) ) , ∀ ( _ : ( Nat.Prime p ) ) , ∀ ( _ : ( Nat.ModEq 3 p 2 ) ) , ∀ ( P : ( Equiv.Perm ( Fin p ) ) ) , ∀ ( _ : ( ∀ i : ( Fin p ) , ( ( P i ) = ( Calculus.mulMod ( ( Calculus.mulMod ( i : Fin p ) i ) : Fin p ) i ) ) ) ) , ( ( ( Equiv.Perm.signAux P ) = 1 ) ↔ ( Nat.ModEq 4 p 3 ) )
```

### `putnam_2013_b1` · `PutnamBench.putnam_2013_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( c : ( ℕ → ℤ ) ) , ∀ ( _ : ( ( c 1 ) = 1 ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n > 0 ) ) , ( ( c ( 2 * n ) ) = ( c n ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n > 0 ) ) , ( ( c ( ( 2 * n ) + 1 ) ) = ( ( ( - 1 ) ^ n ) * ( c n ) ) ) ) ) , ( ( ∑ ( n : ↥ ( Calculus.numbersFrom 1 2013 ) ) , ( ( c n ) * ( c ( n + 2 ) ) ) ) = PutnamBench.putnam_2013_b1_solution )
```

### `putnam_2013_b2` · `PutnamBench.putnam_2013_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( C : ( ℕ → ( Set ( ℝ → ℝ ) ) ) ) , ∀ ( _ : ( ∀ N : ℕ , ( ( C N ) = { f : ( ℝ → ℝ ) | ( ( ∀ x : ℝ , ( ( f x ) ≥ 0 ) ) ∧ ( ∃ a : ( List ℝ ) , ( ( List.length a = ( N + 1 ) ) ∧ ( ( ∀ n : ( Fin ( N + 1 ) ) , ( ∀ ( _ : ( 3 ∣ ( n : ℕ ) ) ) , ( ( Calculus.entryOrZero a n ) = 0 ) ) ) ∧ ( ∀ x : ℝ , ( ( f x ) = ( 1 + ( ∑ n ∈ Finset.Icc 1 N , ( ( Calculus.entryOrZero a n ) * ( Real.cos ( ( ( 2 * Real.pi ) * n ) * x ) ) ) ) ) ) ) ) ) ) ) } ) ) ) , ( IsGreatest { r : ℝ | ( ∃ f ∈ ( ⋃ N ∈ { m : ℕ | ( m ≥ 1 ) } , ( C N ) ) , ( ( f 0 ) = r ) ) } PutnamBench.putnam_2013_b2_solution )
```

### `putnam_2013_b3` · `PutnamBench.putnam_2013_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∀ ( n : ℕ ) , ∀ ( P : ( Finset ( Finset ( Fin n ) ) ) ) , ∀ ( f : ( ( Finset ( Fin n ) ) → ℝ ) ) , ∀ ( _ : ( P ≠ ∅ ) ) , ∀ ( _ : ( ∀ S ∈ P , ∀ S' ∈ P , ( ( ( S ∪ S' ) ∈ P ) ∧ ( ( S ∩ S' ) ∈ P ) ) ) ) , ∀ ( _ : ( ∀ S ∈ P , ( ∀ ( _ : ( S ≠ ∅ ) ) , ( ∃ T ∈ P , ( ( T ⊂ S ) ∧ ( ( ( Finset.card T ) + 1 ) = ( Finset.card S ) ) ) ) ) ) ) , ∀ ( _ : ( ( f ∅ ) = 0 ) ) , ∀ ( _ : ( ∀ S ∈ P , ∀ S' ∈ P , ( ( f ( S ∪ S' ) ) = ( ( ( f S ) + ( f S' ) ) - ( f ( S ∩ S' ) ) ) ) ) ) , depends_only% [ n , P , f ] ( ∃ r : ( ( Fin n ) → ℝ ) , ∀ S ∈ P , ( ( f S ) = ( ∑ i ∈ S , ( r i ) ) ) ) ) ↔ PutnamBench.putnam_2013_b3_solution
```

### `putnam_2013_b4` · `PutnamBench.putnam_2013_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( «μ» Var M : ( ( _root_.ContinuousMap ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ℝ ) → ℝ ) ) , ∀ ( _ : ( ∀ f : ( _root_.ContinuousMap ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ℝ ) , ( ( «μ» f ) = ( Calculus.integralAll ( fun ( x : ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) => ( f x ) ) ) ) ) ) , ∀ ( _ : ( ∀ f : ( _root_.ContinuousMap ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ℝ ) , ( ( Var f ) = ( Calculus.integralAll ( fun ( x : ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ) => ( ( ( f x ) - ( «μ» f ) ) ^ 2 ) ) ) ) ) ) , ∀ ( _ : ( ∀ f : ( _root_.ContinuousMap ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ℝ ) , ( _root_.IsGreatest ( Set.range ( _root_.abs ∘ f ) ) ( M f ) ) ) ) , ∀ ( f g : ( _root_.ContinuousMap ( ↥ ( Set.Icc ( 0 : ℝ ) 1 ) ) ℝ ) ) , ( ( Var ( f * g ) ) ≤ ( ( ( 2 * ( Var f ) ) * ( ( M g ) ^ 2 ) ) + ( ( 2 * ( Var g ) ) * ( ( M f ) ^ 2 ) ) ) )
```

### `putnam_2013_b5` · `PutnamBench.putnam_2013_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 1 ) ) , ∀ ( k : ( ↥ ( Calculus.numbersFrom 1 n ) ) ) , ∀ ( fiter : ( ∀ ( f : ( ( ↥ ( Calculus.numbersFrom 1 n ) ) → ( ↥ ( Calculus.numbersFrom 1 n ) ) ) ) , Prop ) ) , ∀ ( _ : ∀ ( f : ( ( ↥ ( Calculus.numbersFrom 1 n ) ) → ( ↥ ( Calculus.numbersFrom 1 n ) ) ) ) , ( ( fiter f ) ↔ ( ∀ x : ( ↥ ( Calculus.numbersFrom 1 n ) ) , ( ∃ j : ℕ , ( ( Nat.iterate f j x ) ≤ k ) ) ) ) ) , ( ( Set.encard { f : ( ( ↥ ( Calculus.numbersFrom 1 n ) ) → ( ↥ ( Calculus.numbersFrom 1 n ) ) ) | ( fiter f ) } ) = ( k * ( n ^ ( IRStatement.natSub n 1 ) ) ) )
```

### `putnam_2014_b1` · `PutnamBench.putnam_2014_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( overexpansion : ( ∀ ( N : ℕ ) ( d : ( List ℕ ) ) , Prop ) ) , ∀ ( _ : overexpansion = ( fun ( N : ℕ ) ( d : ( List ℕ ) ) => ( ( N = ( ∑ ( i : Fin ( List.length d ) ) , ( ( Calculus.entry d i ) * ( 10 ^ ( i : ℕ ) ) ) ) ) ∧ ( ( ( List.getLastI d ) ≠ 0 ) ∧ ( ∀ a ∈ d , ( a ∈ ( Finset.range ( 10 + 1 ) ) ) ) ) ) ) ) , ∀ ( S : ( Set ℕ ) ) , ∀ ( _ : ( ∀ N : ℕ , ( ( N ∈ S ) ↔ ( ( N > 0 ) ∧ ( ExistsUnique ( fun ( d : ( List ℕ ) ) => ( overexpansion N d ) ) ) ) ) ) ) , ( S = PutnamBench.putnam_2014_b1_solution )
```

### `putnam_2014_b2` · `PutnamBench.putnam_2014_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsGreatest { t : ℝ | ( ∃ f : ( ℝ → ℝ ) , ( ( ∀ x : ( ↥ ( Set.Icc ( 1 : ℝ ) 3 ) ) , ( ( ( - 1 ) ≤ ( f x ) ) ∧ ( ( f x ) ≤ 1 ) ) ) ∧ ( ( ( Calculus.integralOver ( Set.Ioo ( 1 : ℝ ) 3 ) ( fun x => ( f x ) ) ) = 0 ) ∧ ( ( Calculus.integralOver ( Set.Ioo ( 1 : ℝ ) 3 ) ( fun x => ( ( f x ) / x ) ) ) = t ) ) ) ) } PutnamBench.putnam_2014_b2_solution )
```

### `putnam_2014_b3` · `PutnamBench.putnam_2014_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m n : ℕ ) , ∀ ( A : ( Matrix ( Fin m ) ( Fin n ) ℚ ) ) , ∀ ( _ : ( ( m > 0 ) ∧ ( n > 0 ) ) ) , ∀ ( _ : ( ( Set.encard { p : ℕ | ( ( Nat.Prime p ) ∧ ( ∃ i : ( Fin m ) , ∃ j : ( Fin n ) , ( ( abs ( A i j ) ) = p ) ) ) } ) ≥ ( m + n ) ) ) , ( ( Matrix.rank A ) ≥ 2 )
```

### `putnam_2014_b4` · `PutnamBench.putnam_2014_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( P : ( Polynomial ℂ ) ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( _ : ( ( ( Polynomial.degree P ) = n ) ∧ ( ∀ ( k : ℕ ) , ( ( 0 ≤ k ) ∧ ( k ≤ n ) ) → ( ( Polynomial.coeff P k ) = ( 2 ^ ( k * ( IRStatement.natSub n k ) ) ) ) ) ) ) , ∀ r ∈ ( Polynomial.roots P ) , ( ( Complex.im r ) = 0 )
```

### `putnam_2014_b6` · `PutnamBench.putnam_2014_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∃ K : ℝ , ( ( K > 0 ) ∧ ( ∀ x ∈ ( Set.Icc ( 0 : ℝ ) 1 ) , ∀ y ∈ ( Set.Icc ( 0 : ℝ ) 1 ) , ( ( abs ( ( f x ) - ( f y ) ) ) ≤ ( K * ( abs ( x - y ) ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ ( r : ℚ ) , ( ( 0 ≤ r ) ∧ ( r ≤ 1 ) ) → ( ∃ a b : ℤ , ( ( f r ) = ( a + ( b * r ) ) ) ) ) ) , ( ∃ I : ( Finset ( _root_.Interval ℝ ) ) , ( ∀ «Iᵢ» ∈ I , depends_only% [ f , I , «Iᵢ» ] ( ∃ m c : ℝ , ∀ x ∈ ( Interval.coeHom «Iᵢ» ) , ( ( f x ) = ( c + ( m * x ) ) ) ) ) ∧ ( ( ( Set.Icc ( 0 : ℝ ) 1 ) = ( ⋃ «Iᵢ» ∈ I , ( Interval.coeHom «Iᵢ» ) ) ) ) )
```

### `putnam_2015_b1` · `PutnamBench.putnam_2015_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( nzeros : ( ( ℝ → ℝ ) → ℕ → Prop ) ) , ∀ ( _ : ( ( ContDiff ℝ 2 f ) ∧ ( Differentiable ℝ ( iteratedDeriv 2 ( f : ℝ → _ ) ) ) ) ) , ∀ ( _ : ( ∀ g : ( ℝ → ℝ ) , ( ∀ n : ℕ , ( ( ( nzeros g n ) ) = ( ( ( Set.encard { x : ℝ | ( ( g x ) = 0 ) } ) ≥ n ) ) ) ) ) ) , ∀ ( _ : ( nzeros f 5 ) ) , ( nzeros ( ( ( f + ( 6 * ( deriv ( f : ℝ → _ ) ) ) ) + ( 12 * ( iteratedDeriv 2 ( f : ℝ → _ ) ) ) ) + ( 8 * ( iteratedDeriv 3 ( f : ℝ → _ ) ) ) ) 2 )
```

### `putnam_2015_b2` · `PutnamBench.putnam_2015_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( sets : ( ℕ → ( Set ℕ ) ) ) , ∀ ( Smin3 : ( ( Set ℕ ) → ( Fin 3 ) → ℕ ) ) , ∀ ( sums : ( ℕ → ℕ ) ) , ∀ ( _ : ( ( sets 0 ) = { m : ℕ | ( m ≥ 1 ) } ) ) , ∀ ( _ : ( ∀ S : ( Set ℕ ) , ( ∀ ( _ : ( ( Set.encard S ) ≥ 3 ) ) , ( ( ( Smin3 S 0 ) = ( InfSet.sInf S ) ) ∧ ( ( ( Smin3 S 1 ) = ( InfSet.sInf ( S \ ( { ( Smin3 S 0 ) } ) ) ) ) ∧ ( ( Smin3 S 2 ) = ( InfSet.sInf ( S \ { ( Smin3 S 0 ) , ( Smin3 S 1 ) } ) ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( sums n ) = ( ( ( Smin3 ( sets n ) 0 ) + ( Smin3 ( sets n ) 1 ) ) + ( Smin3 ( sets n ) 2 ) ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( sets ( n + 1 ) ) = ( ( sets n ) \ { ( Smin3 ( sets n ) 0 ) , ( Smin3 ( sets n ) 1 ) , ( Smin3 ( sets n ) 2 ) , ( sums n ) } ) ) ) ) , ( ( ∃ n : ℕ , ( List.IsPrefix [ 5 , 1 , 0 , 2 ] ( Nat.digits 10 ( sums n ) ) ) ) ) ↔ PutnamBench.putnam_2015_b2_solution
```

### `putnam_2015_b3` · `PutnamBench.putnam_2015_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( M : ( Matrix ( Fin 2 ) ( Fin 2 ) ℝ ) ) , ∀ ( S : _ ) , ∀ ( _ : S = { M' : ( Matrix ( Fin 2 ) ( Fin 2 ) ℝ ) | ( ( ( ( M' 0 1 ) - ( M' 0 0 ) ) = ( ( M' 1 0 ) - ( M' 0 1 ) ) ) ∧ ( ( ( M' 1 0 ) - ( M' 0 1 ) ) = ( ( M' 1 1 ) - ( M' 1 0 ) ) ) ) } ) , ( ( ( M ∈ S ) ) ∧ ( ( ∃ k : ℕ , ( ( k > 1 ) ∧ ( ( M ^ k ) ∈ S ) ) ) ) ) ↔ ( M ∈ PutnamBench.putnam_2015_b3_solution )
```

### `putnam_2015_b4` · `PutnamBench.putnam_2015_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( quotientof : ( ℚ → ( ℤ × ℕ ) ) ) , ∀ ( _ : ( ∀ q : ℚ , ( ( quotientof q ) = ( ( Rat.num q ) , ( Rat.den q ) ) ) ) ) , ( ( quotientof ( _root_.tsum ( fun t => ( if ir_h : ( ( ∀ n : ( Fin 3 ) , ( ( t n ) > 0 ) ) ∧ ( ( ( t 0 ) < ( ( t 1 ) + ( t 2 ) ) ) ∧ ( ( ( t 1 ) < ( ( t 2 ) + ( t 0 ) ) ) ∧ ( ( t 2 ) < ( ( t 0 ) + ( t 1 ) ) ) ) ) ) then ( ( 2 ^ ( t 0 ) ) / ( ( 3 ^ ( t 1 ) ) * ( 5 ^ ( t 2 ) ) ) ) else 0 ) ) ( SummationFilter.unconditional ( ( Fin 3 ) → ℤ ) ) ) ) = PutnamBench.putnam_2015_b4_solution )
```

### `putnam_2015_b5` · `PutnamBench.putnam_2015_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( ℕ → ℕ ) ) , ∀ ( _ : @Eq ( ℕ → ℕ ) P ( fun n => ( Set.ncard { pi : ( ( ↥ ( Finset.Icc 1 n ) ) → ( ↥ ( Finset.Icc 1 n ) ) ) | ( ( Function.Bijective pi ) ∧ ( ∀ ( i j : ( ↥ ( Finset.Icc 1 n ) ) ) , ( ∀ ( _ : ( ( Nat.dist i j ) = 1 ) ) , ( ( Nat.dist ( pi i ) ( pi j ) ) ≤ 2 ) ) ) ) } ) ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 2 ) ) , ( ( ( ( ( ( P ( n + 5 ) ) - ( P ( n + 4 ) ) ) - ( P ( n + 3 ) ) ) + ( P n ) ) : ℤ ) = ( PutnamBench.putnam_2015_b5_solution : ℤ ) )
```

### `putnam_2015_b6` · `PutnamBench.putnam_2015_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( A : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ k : ℕ , ∀ ( _ : ( k > 0 ) ) , ( ( A k ) = ( Set.encard { j : ℕ | ( ( _root_.Odd j ) ∧ ( ( j ∣ k ) ∧ ( j < ( Real.sqrt ( 2 * k ) ) ) ) ) } ) ) ) ) , ( Filter.Tendsto ( fun ( K : ℕ ) => ( ( ∑ k ∈ Finset.Icc 1 K , ( ( ( - 1 ) ^ ( ( k : ℝ ) - 1 ) ) * ( ( A k ) / k ) ) ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_2015_b6_solution ) )
```

### `putnam_2016_b1` · `PutnamBench.putnam_2016_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( x 0 ) = 1 ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( x ( n + 1 ) ) = ( Real.log ( ( Real.exp ( x n ) ) - ( x n ) ) ) ) ) ) , ( ( ∑' ( n : ℕ ) , ( ( x n ) : ℝ ) ) = PutnamBench.putnam_2016_b1_solution )
```

### `putnam_2016_b2` · `PutnamBench.putnam_2016_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( squarish : ( ℤ → Prop ) ) , ∀ ( _ : ∀ ( n : ℤ ) , ( squarish n ↔ ( ( _root_.IsSquare n ) ∨ ( ∃ w : ℤ , ( ( _root_.IsSquare ( abs ( n - ( w ^ 2 ) ) ) ) ∧ ( ∀ v : ℕ , ( ( abs ( n - ( w ^ 2 ) ) ) ≤ ( abs ( n - ( v ^ 2 ) ) ) ) ) ) ) ) ) ) , ∀ ( S : ( ℤ → ℕ ) ) , ∀ ( _ : @Eq ( ℤ → ℕ ) S ( fun n => ( Finset.card ( Finset.filter ( fun i => ( squarish i ) ) ( Finset.Icc 1 n ) ) ) ) ) , ∀ ( p : ( ∀ ( α β : ℝ ) , Prop ) ) , ∀ ( _ : ∀ ( α β : ℝ ) , ( ( p α β ) ↔ ( ( α > 0 ) ∧ ( β > 0 ) ∧ ( Filter.Tendsto ( fun ( N : ℤ ) => ( ( ( S N ) : ℝ ) / ( N ^ α ) ) ) Filter.atTop ( nhds β ) ) ) ) ) , ( ∀ ( α β : ℝ ) , ( ( ( α , β ) = PutnamBench.putnam_2016_b2_solution ) ↔ ( p α β ) ) ) ∨ ( ( ¬ ( ∃ ( α β : ℝ ) , ( p α β ) ) ) )
```

### `putnam_2016_b3` · `PutnamBench.putnam_2016_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ( ( Fin 2 ) → ℝ ) ) ) , ∀ ( _ : ( ∀ A ∈ S , ∀ B ∈ S , ∀ C ∈ S , ( ( Calculus.vol ( convexHull ℝ { A , B , C } ) ) ≤ 1 ) ) ) , ( ∃ A' B' C' : ( ( Fin 2 ) → ℝ ) , ( ( ( Calculus.vol ( convexHull ℝ { A' , B' , C' } ) ) = 4 ) ∧ ( ( SetLike.coe S ) ⊆ ( convexHull ℝ { A' , B' , C' } ) ) ) )
```

### `putnam_2016_b4` · `PutnamBench.putnam_2016_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 1 ) ) , ∀ ( mats01 : _ ) , ∀ ( _ : mats01 = { A : ( Matrix ( Fin ( 2 * n ) ) ( Fin ( 2 * n ) ) ℝ ) | ( ∀ ( i j : ( Fin ( 2 * n ) ) ) , ( ( ( A i j ) = 0 ) ∨ ( ( A i j ) = 1 ) ) ) } ) , ( ( ( ∑' ( A : ↥ mats01 ) , ( Matrix.det ( ( A : ( Matrix ( Fin ( 2 * n ) ) ( Fin ( 2 * n ) ) ℝ ) ) - ( Matrix.transpose A ) ) ) ) / ( Set.ncard mats01 ) ) = ( PutnamBench.putnam_2016_b4_solution n ) )
```

### `putnam_2016_b5` · `PutnamBench.putnam_2016_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ( ↥ ( Set.Ioi ( 1 : ℝ ) ) ) → ( ↥ ( Set.Ioi ( 1 : ℝ ) ) ) ) ) , ( f ∈ PutnamBench.putnam_2016_b5_solution ) ↔ ( ∀ ( x y : ( ↥ ( Set.Ioi ( 1 : ℝ ) ) ) ) , ∀ ( _ : ( ( ( x ^ 2 ) ≤ ( y : ℝ ) ) ∧ ( ( y : ℝ ) ≤ ( x ^ 3 ) ) ) ) , ( ( ( ( f x ) ^ 2 ) ≤ ( ( f y ) : ℝ ) ) ∧ ( ( ( f y ) : ℝ ) ≤ ( ( f x ) ^ 3 ) ) ) )
```

### `putnam_2016_b6` · `PutnamBench.putnam_2016_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∑' ( k : ℕ ) , ( ( ( ( ( - 1 ) ^ ( ( ( k : ℤ ) + 1 ) - 1 ) ) / ( k + 1 ) ) * ( ∑' ( n : ℕ ) , ( ( 1 / ( ( ( k + 1 ) * ( 2 ^ n ) ) + 1 ) ) : ℝ ) ) ) : ℝ ) ) = PutnamBench.putnam_2016_b6_solution )
```

### `putnam_2017_b1` · `PutnamBench.putnam_2017_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( lines : ( Set ( Set ( ( Fin 2 ) → ℝ ) ) ) ) , ∀ ( L₁ L₂ : ( Set ( ( Fin 2 ) → ℝ ) ) ) , ∀ ( _ : ( ( L₁ ∈ lines ) ∧ ( L₂ ∈ lines ) ) ) , ∀ ( _ : ( L₁ ≠ L₂ ) ) , ∀ ( _ : ( lines = { L : ( Set ( ( Fin 2 ) → ℝ ) ) | ( ∃ v w : ( ( Fin 2 ) → ℝ ) , ( ( w ≠ 0 ) ∧ ( L = { p : ( ( Fin 2 ) → ℝ ) | ( ∃ t : ℝ , ( p = ( v + ( t • w ) ) ) ) } ) ) ) } ) ) , ( ( L₁ ∩ L₂ ) ≠ ∅ ) ↔ ( ∀ ( «λ» : ℝ ) , ∀ ( _ : ( «λ» ≠ 0 ) ) , ∀ ( P : ( ( Fin 2 ) → ℝ ) ) , ∀ ( _ : ( ( P ∉ L₁ ) ∧ ( P ∉ L₂ ) ) ) , ( ∃ A₁ A₂ : ( ( Fin 2 ) → ℝ ) , ( ( A₁ ∈ L₁ ) ∧ ( ( A₂ ∈ L₂ ) ∧ ( ( A₂ - P ) = ( «λ» • ( A₁ - P ) ) ) ) ) ) )
```

### `putnam_2017_b2` · `PutnamBench.putnam_2017_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( ℤ → ℕ → ℤ ) ) , ∀ ( p : ( ℤ → ℕ → Prop ) ) , ∀ ( q : ( ℤ → Prop ) ) , ∀ ( _ : ( S = ( fun ( a : ℤ ) ( k : ℕ ) => ( ∑ i ∈ Finset.range k , ( a + i ) ) ) ) ) , ∀ ( _ : ( ∀ N : ℤ , ( ∀ k : ℕ , ( ( p N k ) ↔ ( ∃ a : ℤ , ( ( a > 0 ) ∧ ( ( S a k ) = N ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ N : ℤ , ( ( q N ) ↔ ( ( p N 2017 ) ∧ ( ∀ k : ℕ , ∀ ( _ : ( k > 1 ) ) , ∀ ( _ : ( k ≠ 2017 ) ) , ( ¬ ( p N k ) ) ) ) ) ) ) , ( IsLeast { a : ℤ | ( q ( S a 2017 ) ) } PutnamBench.putnam_2017_b2_solution )
```

### `putnam_2017_b3` · `PutnamBench.putnam_2017_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( c : ( ℕ → ℝ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( ( c n ) = 0 ) ∨ ( ( c n ) = 1 ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( ( f x ) = ( ∑' ( n : ℕ ) , ( ( ( c n ) * ( x ^ n ) ) : ℝ ) ) ) ) ) , ∀ ( _ : ( ( f ( 2 / 3 ) ) = ( 3 / 2 ) ) ) , ( _root_.Irrational ( f ( 1 / 2 ) ) )
```

### `putnam_2017_b4` · `PutnamBench.putnam_2017_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ∑' ( k : ℕ ) , ( ( ( ( ( ( 3 * ( Real.log ( ( 4 * k ) + 2 ) ) ) / ( ( 4 * k ) + 2 ) ) - ( ( Real.log ( ( 4 * k ) + 3 ) ) / ( ( 4 * k ) + 3 ) ) ) - ( ( Real.log ( ( 4 * k ) + 4 ) ) / ( ( 4 * k ) + 4 ) ) ) - ( ( Real.log ( ( 4 * k ) + 5 ) ) / ( ( 4 * k ) + 5 ) ) ) : ℝ ) ) = PutnamBench.putnam_2017_b4_solution )
```

### `putnam_2017_b6` · `PutnamBench.putnam_2017_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ( ( ↥ ( Finset.range ( 63 + 1 ) ) ) → ( ↥ ( Finset.Icc 1 2017 ) ) ) ) ) , ∀ ( _ : ( ∀ x : ( ( ↥ ( Finset.range ( 63 + 1 ) ) ) → ( ↥ ( Finset.Icc 1 2017 ) ) ) , ( ( x ∈ S ) ↔ ( ( Function.Injective x ) ∧ ( 2017 ∣ ( ∑ ( i : ↥ ( Finset.range ( 63 + 1 ) ) ) , ( if ir_h : ( i ≤ ( ⟨ 1 , by ( try simp only [ IRStatement.natSub , IRStatement.natDiv ] at * ) ; first | assumption | exact ⟨ _ , rfl ⟩ | omega | simp ⟩ ) ) then ( ( x i ) : ℤ ) else ( i * ( ( x i ) : ℤ ) ) ) ) ) ) ) ) ) , ( ( Finset.card S ) = PutnamBench.putnam_2017_b6_solution )
```

### `putnam_2018_b1` · `PutnamBench.putnam_2018_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P Pvdiff : ( Finset ( ( Fin 2 ) → ℤ ) ) ) , ∀ ( v : ( ( Fin 2 ) → ℤ ) ) , ∀ ( _ : ( P = { v' : ( ( Fin 2 ) → ℤ ) | ( ( 0 ≤ ( v' 0 ) ) ∧ ( ( v' 0 ) ≤ 2 ) ∧ ( ( 0 ≤ ( v' 1 ) ) ∧ ( ( v' 1 ) ≤ 100 ) ) ) } ) ) , ∀ ( _ : ( Pvdiff = ( P \ ( { v } ) ) ) ) , ( ( ( v ∈ P ) ) ∧ ( ( ∃ Q R : ( Finset ( ( Fin 2 ) → ℤ ) ) , ( ( ( Q ∪ R ) = Pvdiff ) ∧ ( ( ( Q ∩ R ) = ∅ ) ∧ ( ( ( Finset.card Q ) = ( Finset.card R ) ) ∧ ( ( ( ∑ q ∈ Q , ( q 0 ) ) = ( ∑ r ∈ R , ( r 0 ) ) ) ∧ ( ( ∑ q ∈ Q , ( q 1 ) ) = ( ∑ r ∈ R , ( r 1 ) ) ) ) ) ) ) ) ) ) ↔ ( v ∈ PutnamBench.putnam_2018_b1_solution )
```

### `putnam_2018_b2` · `PutnamBench.putnam_2018_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( f : ( ℕ → ( ℂ → ℂ ) ) ) , ∀ ( _ : ( ∀ z : ℂ , ( ( f n z ) = ( ∑ i ∈ Finset.range n , ( ( n - i ) * ( z ^ i ) ) ) ) ) ) , ∀ ( z : ℂ ) , ∀ ( _ : ( ( Norm.norm z ) ≤ 1 ) ) , ( ( f n z ) ≠ 0 )
```

### `putnam_2018_b3` · `PutnamBench.putnam_2018_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ( ( ( n < ( 10 ^ 100 ) ) ∧ ( ( n ∣ ( 2 ^ n ) ) ∧ ( ( ( ( n : ℤ ) - 1 ) ∣ ( ( 2 ^ n ) - 1 ) ) ∧ ( ( ( n : ℤ ) - 2 ) ∣ ( ( 2 ^ n ) - 2 ) ) ) ) ) ) ↔ ( n ∈ PutnamBench.putnam_2018_b3_solution )
```

### `putnam_2018_b4` · `PutnamBench.putnam_2018_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ℝ ) , ∀ ( x : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( x 0 ) = 1 ) ) , ∀ ( _ : ( ( ( x 1 ) = a ) ∧ ( ( x 2 ) = a ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( x ( n + 3 ) ) = ( ( ( 2 * ( x ( n + 2 ) ) ) * ( x ( n + 1 ) ) ) - ( x n ) ) ) ) ) , ∀ ( _ : ( ∃ n : ℕ , ( ( x n ) = 0 ) ) ) , ( ∃ c : ℕ , ( ( c > 0 ) ∧ ( Function.Periodic x c ) ) )
```

### `putnam_2018_b5` · `PutnamBench.putnam_2018_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ( ( Fin 2 ) → ℝ ) → ( ( Fin 2 ) → ℝ ) ) ) , ∀ ( _ : ( ContDiff ℝ 1 f ) ) , ∀ ( _ : ( ∀ x : ( ( Fin 2 ) → ℝ ) , ( ∀ ( i j : ( Fin 2 ) ) , ( 0 < ( ( Calculus.partialDeriv f i ) x j ) ) ) ) ) , ∀ ( _ : ( ∀ x : ( ( Fin 2 ) → ℝ ) , ( 0 < ( ( ( ( Calculus.derivAlong f ( ![ 1 , 0 ] ) ) x 0 ) * ( ( Calculus.derivAlong f ( ![ 0 , 1 ] ) ) x 1 ) ) - ( ( 1 / 4 ) * ( ( ( ( Calculus.derivAlong f ( ![ 1 , 0 ] ) ) x 1 ) + ( ( Calculus.derivAlong f ( ![ 0 , 1 ] ) ) x 0 ) ) ^ 2 ) ) ) ) ) ) , ( Function.Injective f )
```

### `putnam_2018_b6` · `PutnamBench.putnam_2018_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( Finset ( ( Fin ( 2017 + 1 ) ) → ℤ ) ) ) , ∀ ( _ : ( ( SetLike.coe S ) = { s : ( ( Fin ( 2017 + 1 ) ) → ℤ ) | ( ( ∀ i : ( Fin ( 2017 + 1 ) ) , ( ( s i ) ∈ { 1 , 2 , 3 , 4 , 5 , 6 , 10 } ) ) ∧ ( ( ∑ ( i : Fin 2018 ) , ( s i ) ) = 3860 ) ) } ) ) , ( ( ( Finset.card S ) : ℝ ) ≤ ( ( ( 2 ^ 3860 ) * ( ( 2018 / 2048 ) ^ 2018 ) ) : ℝ ) )
```

### `putnam_2019_b1` · `PutnamBench.putnam_2019_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( Pn : ( Set ( ( Fin 2 ) → ℤ ) ) ) , ∀ ( pZtoR : ( ( ( Fin 2 ) → ℤ ) → ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) , ∀ ( sPnsquare : ( ( Finset ( ( Fin 2 ) → ℤ ) ) → Prop ) ) , ∀ ( _ : ( Pn = { p : ( ( Fin 2 ) → ℤ ) | ( ( ( ( p 0 ) = 0 ) ∧ ( ( p 1 ) = 0 ) ) ∨ ( ∃ k : ℕ , ( ( k ≤ n ) ∧ ( ( ( ( p 0 ) ^ 2 ) + ( ( p 1 ) ^ 2 ) ) = ( 2 ^ k ) ) ) ) ) } ) ) , ∀ ( _ : ( ∀ p : ( ( Fin 2 ) → ℤ ) , ( ∀ i : ( Fin 2 ) , ( ( ( pZtoR p ) i ) = ( p i ) ) ) ) ) , ∀ ( _ : ( ∀ sPn : ( Finset ( ( Fin 2 ) → ℤ ) ) , ( ( sPnsquare sPn ) ↔ ( ( ( Finset.card sPn ) = 4 ) ∧ ( ∃ p4 : ( ( Fin ( 3 + 1 ) ) → ( ( Fin 2 ) → ℤ ) ) , ( ( Set.range p4 = ( SetLike.coe sPn ) ) ∧ ( ( ∃ s : ℝ , ( ( s > 0 ) ∧ ( ∀ i : ( Fin ( 3 + 1 ) ) , ( ( Dist.dist ( pZtoR ( p4 i ) ) ( pZtoR ( p4 ( Calculus.addMod ( i : Fin 4 ) 1 ) ) ) ) = s ) ) ) ) ∧ ( ( Dist.dist ( pZtoR ( p4 0 ) ) ( pZtoR ( p4 2 ) ) ) = ( Dist.dist ( pZtoR ( p4 1 ) ) ( pZtoR ( p4 3 ) ) ) ) ) ) ) ) ) ) ) , ( ( Set.encard { sPn : ( Finset ( ( Fin 2 ) → ℤ ) ) | ( ( ( SetLike.coe sPn ) ⊆ Pn ) ∧ ( sPnsquare sPn ) ) } ) = ( PutnamBench.putnam_2019_b1_solution n ) )
```

### `putnam_2019_b2` · `PutnamBench.putnam_2019_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : @Eq ( ℕ → ℝ ) a ( fun n => ( ∑ ( k : ↥ ( Set.Icc 1 ( ( n : ℤ ) - 1 ) ) ) , ( ( Real.sin ( ( ( ( 2 * k ) - 1 ) * Real.pi ) / ( 2 * n ) ) ) / ( ( ( Real.cos ( ( ( k - 1 ) * Real.pi ) / ( 2 * n ) ) ) ^ 2 ) * ( ( Real.cos ( ( k * Real.pi ) / ( 2 * n ) ) ) ^ 2 ) ) ) ) ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ( a n ) / ( n ^ 3 ) ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_2019_b2_solution ) )
```

### `putnam_2019_b3` · `PutnamBench.putnam_2019_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( Q : ( Matrix ( Fin n ) ( Fin n ) ℝ ) ) , ∀ ( _ : ( ∀ ( i j : ( Fin n ) ) , ( ∀ ( _ : ( i ≠ j ) ) , ( ( ( _root_.dotProduct ( Q i ) ( Q j ) ) = 0 ) ∧ ( ( _root_.dotProduct ( Matrix.transpose Q i ) ( Matrix.transpose Q j ) ) = 0 ) ) ) ) ) , ∀ ( _ : ( ∀ i : ( Fin n ) , ( ( ( _root_.dotProduct ( Q i ) ( Q i ) ) = 1 ) ∧ ( ( _root_.dotProduct ( Matrix.transpose Q i ) ( Matrix.transpose Q i ) ) = 1 ) ) ) ) , ∀ ( u : ( Matrix ( Fin n ) ( Fin 1 ) ℝ ) ) , ∀ ( _ : ( ( ( Matrix.transpose u ) * u ) = 1 ) ) , ∀ ( P : ( Matrix ( Fin n ) ( Fin n ) ℝ ) ) , ∀ ( _ : @Eq ( Matrix ( Fin n ) ( Fin n ) ℝ ) P ( ( 1 - ( 2 * ( u * ( Matrix.transpose u ) ) ) ) ) ) , ∀ ( _ : ( ( Matrix.det ( Q - 1 ) ) ≠ 0 ) ) , ( ( Matrix.det ( ( P * Q ) - 1 ) ) = 0 )
```

### `putnam_2019_b4` · `PutnamBench.putnam_2019_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ( ( Fin 2 ) → ℝ ) → ℝ ) ) , ∀ ( vec : ( ℝ → ℝ → ( ( Fin 2 ) → ℝ ) ) ) , ∀ ( _ : ( ContDiff ℝ 2 f ) ) , ∀ ( _ : ( ∀ ( x y : ℝ ) , ( ( ( vec x y 0 ) = x ) ∧ ( ( vec x y 1 ) = y ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ∀ ( _ : ( x ≥ 1 ) ) , ( ∀ y : ℝ , ∀ ( _ : ( y ≥ 1 ) ) , ( ( ( x * ( ( deriv ( ( fun x' => ( f ( vec x' y ) ) ) : ℝ → _ ) ) x ) ) + ( y * ( ( deriv ( ( fun y' => ( f ( vec x y' ) ) ) : ℝ → _ ) ) y ) ) ) = ( ( x * y ) * ( Real.log ( x * y ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ∀ ( _ : ( x ≥ 1 ) ) , ( ∀ y : ℝ , ∀ ( _ : ( y ≥ 1 ) ) , ( ( ( ( x ^ 2 ) * ( ( iteratedDeriv 2 ( ( fun x' => ( f ( vec x' y ) ) ) : ℝ → _ ) ) x ) ) + ( ( y ^ 2 ) * ( ( iteratedDeriv 2 ( ( fun y' => ( f ( vec x y' ) ) ) : ℝ → _ ) ) y ) ) ) = ( x * y ) ) ) ) ) , ( ( InfSet.sInf { r : ℝ | ( ∃ s : ℝ , ( ( s ≥ 1 ) ∧ ( ( ( ( ( f ( vec ( s + 1 ) ( s + 1 ) ) ) - ( f ( vec ( s + 1 ) s ) ) ) - ( f ( vec s ( s + 1 ) ) ) ) + ( f ( vec s s ) ) ) = r ) ) ) } ) = PutnamBench.putnam_2019_b4_solution )
```

### `putnam_2019_b5` · `PutnamBench.putnam_2019_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( F : ( ℕ → ℤ ) ) , ∀ ( P : ( Polynomial ℝ ) ) , ∀ ( _ : ( ∀ ( x : ℕ ) , 1 ≤ x → ( ( F ( x + 2 ) ) = ( ( F ( x + 1 ) ) + ( F x ) ) ) ) ) , ∀ ( _ : ( ( ( F 1 ) = 1 ) ∧ ( ( F 2 ) = 1 ) ) ) , ∀ ( _ : ( ( Polynomial.degree P ) = 1008 ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n ≤ 1008 ) ) , ( ( ( P ( ( 2 * n ) + 1 ) ) : ℝ ) = ( ( F ( ( 2 * n ) + 1 ) ) : ℝ ) ) ) ) , ∀ ( j k : ℕ ) , ( ( ( ( ( P 2019 ) : ℝ ) = ( ( ( F j ) - ( F k ) ) : ℝ ) ) ∧ ( ( j ≥ 1 ) ∧ ( k ≥ 1 ) ) ) ) ↔ ( ( j , k ) = PutnamBench.putnam_2019_b5_solution )
```

### `putnam_2019_b6` · `PutnamBench.putnam_2019_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( neighbors : ( ∀ ( p q : ( ( Fin n ) → ℤ ) ) , Prop ) ) , ∀ ( _ : ∀ ( p q : ( ( Fin n ) → ℤ ) ) , ( ( neighbors p q ) ↔ ( ∃ i : ( Fin n ) , ( ( ( abs ( ( p i ) - ( q i ) ) ) = 1 ) ∧ ( ∀ j : ( Fin n ) , ∀ ( _ : ( j ≠ i ) ) , ( ( p j ) = ( q j ) ) ) ) ) ) ) , ( ( ( 1 ≤ n ) ) ∧ ( ( ∃ S : ( Set ( ( Fin n ) → ℤ ) ) , ( ∀ p ∈ S , ∀ ( q : ( ( Fin n ) → ℤ ) ) , ∀ ( _ : ( neighbors p q ) ) , ( q ∉ S ) ) ∧ ( ∀ ( p : ( ( Fin n ) → ℤ ) ) , ∀ ( _ : ( p ∉ S ) ) , ( ( Set.encard { q ∈ S | ( neighbors p q ) } ) = 1 ) ) ) ) ) ↔ ( n ∈ PutnamBench.putnam_2019_b6_solution )
```

Grammar regression for Decade2010B: 5594/5594 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## Decade2020A

SHA-256 of the checked page: `6b95cee767381245cbd0efbb9e5f7bbe1a941e7aa027f9d2b383f5c2a34cb1b9`
SHA-256 of the Lean files that declare its statements: `6cf54a5ed98920b2a27fdf570755e6d98476f88a4663a8f42ff88f1d8c42996e`

### `putnam_2020_a1` · `PutnamBench.putnam_2020_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( Set.ncard { x : ℕ | ( ( 2020 ∣ x ) ∧ ( ( ( ( Nat.log 10 x ) + 1 ) ≤ 2020 ) ∧ ( ∃ k l : ℕ , ( ( k ≥ l ) ∧ ( x = ( ∑ i ∈ Finset.range ( ( IRStatement.natSub k l ) + 1 ) , ( 10 ^ ( i + l ) ) ) ) ) ) ) ) } ) = PutnamBench.putnam_2020_a1_solution )
```

### `putnam_2020_a2` · `PutnamBench.putnam_2020_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k : ℕ ) , ( ( ∑ j ∈ Finset.Icc 0 k , ( ( 2 ^ ( IRStatement.natSub k j ) ) * ( Nat.choose ( k + j ) j ) ) ) = ( PutnamBench.putnam_2020_a2_solution k ) )
```

### `putnam_2020_a3` · `PutnamBench.putnam_2020_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( a 0 ) = ( Real.pi / 2 ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( a ( n + 1 ) ) = ( Real.sin ( a n ) ) ) ) ) , ( ( ∃ L : ℝ , ( Filter.Tendsto ( fun ( m : ℕ ) => ( ( ∑ n ∈ Finset.Icc 1 m , ( ( a n ) ^ 2 ) ) : ℝ ) ) Filter.atTop ( nhds L ) ) ) ) ↔ PutnamBench.putnam_2020_a3_solution
```

### `putnam_2020_a5` · `PutnamBench.putnam_2020_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a : ( ℤ → ℕ ) ) , ∀ ( _ : @Eq ( ℤ → ℕ ) a ( fun n => ( Set.ncard { S : ( Finset ℕ ) | ( ( ∀ k ∈ S , ( k > 0 ) ) ∧ ( ( ∑ ( k : ↥ S ) , ( Nat.fib k ) ) = n ) ) } ) ) ) , ( IsGreatest { n : ℤ | ( ( a n ) = 2020 ) } PutnamBench.putnam_2020_a5_solution )
```

### `putnam_2020_a6` · `PutnamBench.putnam_2020_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℤ → ℝ → ℝ ) ) , ∀ ( _ : @Eq ( ℤ → ℝ → ℝ ) f ( fun N x => ( ∑ n ∈ Finset.Icc 0 N , ( ( ( ( N + ( 1 / 2 ) ) - n ) / ( ( N + 1 ) * ( ( 2 * n ) + 1 ) ) ) * ( Real.sin ( ( ( 2 * n ) + 1 ) * x ) ) ) ) ) ) , ( PutnamBench.putnam_2020_a6_solution = ( SupSet.sSup { y : ℝ | ( ∃ N : ℤ , ( ( N > 0 ) ∧ ( ∃ x : ℝ , ( y = ( f N x ) ) ) ) ) } ) )
```

### `putnam_2021_a2` · `PutnamBench.putnam_2021_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( g : ( ℝ → ℝ ) ) , ∀ ( _ : ( ∀ x : ℝ , ∀ ( _ : ( x > 0 ) ) , ( Filter.Tendsto ( fun ( r : ℝ ) => ( ( ( ( ( x + 1 ) ^ ( r + 1 ) ) - ( x ^ ( r + 1 ) ) ) ^ ( 1 / r ) ) : ℝ ) ) ( nhdsWithin 0 { r : ℝ | r > 0 } ) ( nhds ( g x ) ) ) ) ) , ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( ( g x ) / x ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_2021_a2_solution ) )
```

### `putnam_2021_a3` · `PutnamBench.putnam_2021_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( N : ℕ ) , ∀ ( Nsphere : _ ) , ∀ ( _ : Nsphere = { p : ( EuclideanSpace ℝ ( Fin 3 ) ) | ( ( ( ( ( p 0 ) ^ 2 ) + ( ( p 1 ) ^ 2 ) ) + ( ( p 2 ) ^ 2 ) ) = N ) } ) , ∀ ( intcoords : ( ∀ ( p : ( EuclideanSpace ℝ ( Fin 3 ) ) ) , Prop ) ) , ∀ ( _ : ∀ ( p : ( EuclideanSpace ℝ ( Fin 3 ) ) ) , ( ( intcoords p ) ↔ ( ∀ i : ( Fin 3 ) , ( ( p i ) = ( _root_.round ( p i ) ) ) ) ) ) , ( ( ( 0 < N ) ) ∧ ( ( ∃ A B C D : ( EuclideanSpace ℝ ( Fin 3 ) ) , ( ( A ∈ Nsphere ) ) ∧ ( ( ( B ∈ Nsphere ) ) ∧ ( ( ( C ∈ Nsphere ) ) ∧ ( ( ( D ∈ Nsphere ) ) ∧ ( ( ( intcoords A ) ) ∧ ( ( ( intcoords B ) ) ∧ ( ( ( intcoords C ) ) ∧ ( ( ( intcoords D ) ) ∧ ( ( ∃ s : ℝ , ( ( s > 0 ) ∧ ( ( ( Dist.dist A B ) = s ) ∧ ( ( ( Dist.dist A C ) = s ) ∧ ( ( ( Dist.dist A D ) = s ) ∧ ( ( ( Dist.dist B C ) = s ) ∧ ( ( ( Dist.dist B D ) = s ) ∧ ( ( Dist.dist C D ) = s ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ↔ ( N ∈ PutnamBench.putnam_2021_a3_solution )
```

### `putnam_2021_a4` · `PutnamBench.putnam_2021_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : ( ℝ → ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) ) , ∀ ( _ : @Eq ( ℝ → ( Set ( EuclideanSpace ℝ ( Fin 2 ) ) ) ) S ( fun R => ( Metric.ball 0 R ) ) ) , ∀ ( I : ( ℝ → ℝ ) ) , ∀ ( _ : @Eq ( ℝ → ℝ ) I ( fun R => ( Calculus.integralOver ( S R ) ( fun p => ( ( ( 1 + ( 2 * ( ( p 0 ) ^ 2 ) ) ) / ( ( ( 1 + ( ( p 0 ) ^ 4 ) ) + ( ( 6 * ( ( p 0 ) ^ 2 ) ) * ( ( p 1 ) ^ 2 ) ) ) + ( ( p 1 ) ^ 4 ) ) ) - ( ( 1 + ( ( p 1 ) ^ 2 ) ) / ( ( 2 + ( ( p 0 ) ^ 4 ) ) + ( ( p 1 ) ^ 4 ) ) ) ) ) ) ) ) , ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( I x ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_2021_a4_solution ) )
```

### `putnam_2021_a5` · `PutnamBench.putnam_2021_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( j : ℕ ) , ∀ ( A : ( Finset ℕ ) ) , ∀ ( S : ( ℕ → ℕ ) ) , ∀ ( _ : ( A = { n : ℕ | ( ( 1 ≤ n ) ∧ ( n ≤ 2021 ) ∧ ( ( Nat.gcd n 2021 ) = 1 ) ) } ) ) , ∀ ( _ : ( ∀ j' : ℕ , ( ( S j' ) = ( ∑ n ∈ A , ( n ^ j' ) ) ) ) ) , ( ( 2021 ∣ ( S j ) ) ↔ ( j ∈ PutnamBench.putnam_2021_a5_solution ) )
```

### `putnam_2021_a6` · `PutnamBench.putnam_2021_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ∀ ( P : ( Polynomial ℤ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( ( Polynomial.coeff P n ) = 0 ) ∨ ( ( Polynomial.coeff P n ) = 1 ) ) ) ) , ∀ ( _ : ( ∃ Q R : ( Polynomial ℤ ) , ( ( ( Polynomial.degree Q ) > 0 ) ∧ ( ( ( Polynomial.degree R ) > 0 ) ∧ ( P = ( Q * R ) ) ) ) ) ) , ( ( ( ( P 2 ) ≠ 0 ) ) ∧ ( ( ( P 2 ) ≠ 1 ) ) ∧ ( ( ¬ ( _root_.Prime ( P 2 ) ) ) ) ) ) ↔ PutnamBench.putnam_2021_a6_solution
```

### `putnam_2022_a1` · `PutnamBench.putnam_2022_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { ( a , b ) : ( ℝ × ℝ ) | ( ExistsUnique ( fun ( x : ℝ ) => ( ( ( a * x ) + b ) = ( Real.log ( 1 + ( x ^ 2 ) ) ) ) ) ) } = PutnamBench.putnam_2022_a1_solution )
```

### `putnam_2022_a2` · `PutnamBench.putnam_2022_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 2 ) ) , ∀ ( S : _ ) , ∀ ( _ : S = { P : ( Polynomial ℝ ) | ( ( Polynomial.natDegree P ) = n ) } ) , ∀ ( negs : ( ( Polynomial ℝ ) → ℕ ) ) , ∀ ( _ : ( ∀ P : ( Polynomial ℝ ) , ( ( negs P ) = ( ∑ i ∈ Finset.range ( ( Polynomial.natDegree P ) + 1 ) , ( if ir_h : ( ( Polynomial.coeff P i ) < 0 ) then 1 else 0 ) ) ) ) ) , ( ( SupSet.sSup { x : ℕ | ( ∃ P ∈ S , ( ( negs ( P ^ 2 ) ) = x ) ) } ) = ( PutnamBench.putnam_2022_a2_solution n ) )
```

### `putnam_2022_a3` · `PutnamBench.putnam_2022_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p f : ℕ ) , ∀ ( _ : ( ( Nat.Prime p ) ∧ ( p > 5 ) ) ) , ∀ ( _ : ( f = ( Set.ncard { a : ( ℕ → ( ZMod p ) ) | ( ∀ n : ℕ , ( ( ( a n ) ≠ 0 ) ∧ ( ( ( a n ) * ( a ( n + 2 ) ) ) = ( 1 + ( a ( n + 1 ) ) ) ) ) ) } ) ) ) , ( ( Nat.ModEq 5 f 0 ) ∨ ( Nat.ModEq 5 f 2 ) )
```

### `putnam_2022_a4` · `PutnamBench.putnam_2022_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( «Ω» : Type _ ) [ MeasureTheory.MeasureSpace «Ω» ] , let V := ( ir_named% MeasureTheory.MeasureSpace.volume [α] «Ω» ) ; ∀ [ MeasureTheory.IsProbabilityMeasure V ] , ∀ ( X : ( ℕ → ( «Ω» → ℝ ) ) ) , ∀ ( _ : ( ∀ i : ℕ , ( _root_.Measurable ( X i ) ) ) ) , ∀ ( _ : ( ∀ i : ℕ , ( MeasureTheory.pdf.IsUniform ( X i ) ( Set.Icc ( 0 : ℝ ) 1 ) V ( ir_named% MeasureTheory.MeasureSpace.volume [α] ℝ ) ) ) ) , ∀ ( _ : ( ProbabilityTheory.iIndepFun X V ) ) , ∀ ( k : ( «Ω» → ( Set ℕ ) ) ) , ∀ ( _ : ( ∀ «ω» : «Ω» , ( ( k «ω» ) = ( SupSet.sSup { s : ( Set ℕ ) | ( ∃ m : ℕ , ( ( s = ( Set.Iic m ) ) ∧ ( ∀ ( l : ℕ ) , l < m → ( ( X l «ω» ) > ( X ( l + 1 ) «ω» ) ) ) ) ) } ) ) ) ) , ∀ ( S : ( «Ω» → ℝ ) ) , ∀ ( _ : ( ∀ «ω» : «Ω» , ( ( S «ω» ) = ( ∑' ( i : ↥ ( k «ω» ) ) , ( ( X i «ω» ) / ( 2 ^ ( ( i : ℕ ) + 1 ) ) ) ) ) ) ) , ( ( MeasureTheory.integral V ( fun «ω» => ( S «ω» ) ) ) = PutnamBench.putnam_2022_a4_solution )
```

### `putnam_2022_a6` · `PutnamBench.putnam_2022_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( 0 < n ) ) , ( IsGreatest { m : ℕ | ( ∃ x : ( ℕ → ℝ ) , ( ( _root_.StrictMono x ) ∧ ( ( ( - 1 ) < ( x 1 ) ) ∧ ( ( ( x ( 2 * n ) ) < 1 ) ∧ ( ∀ ( k : ℕ ) , ( ( 1 ≤ k ) ∧ ( k ≤ m ) ) → ( ( ∑ i ∈ ( Set.toFinset ( Calculus.numbersFrom 1 n ) ) , ( ( ( x ( 2 * i ) ) ^ ( IRStatement.natSub ( 2 * k ) 1 ) ) - ( ( x ( IRStatement.natSub ( 2 * i ) 1 ) ) ^ ( IRStatement.natSub ( 2 * k ) 1 ) ) ) ) = 1 ) ) ) ) ) ) } ( PutnamBench.putnam_2022_a6_solution n ) )
```

### `putnam_2023_a1` · `PutnamBench.putnam_2023_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℕ → ( ℝ → ℝ ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n > 0 ) ) , ( ( f n ) = ( fun x => ( ∏ i ∈ Finset.Icc 1 n , ( Real.cos ( i * x ) ) ) ) ) ) ) , ( IsLeast { n : ℕ | ( ( 0 < n ) ∧ ( ( abs ( ( iteratedDeriv 2 ( ( f n ) : ℝ → _ ) ) 0 ) ) > 2023 ) ) } PutnamBench.putnam_2023_a1_solution )
```

### `putnam_2023_a2` · `PutnamBench.putnam_2023_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( ( n > 0 ) ∧ ( _root_.Even n ) ) ) , ∀ ( p : ( Polynomial ℝ ) ) , ∀ ( _ : ( ( Polynomial.Monic p ) ∧ ( ( Polynomial.degree p ) = ( 2 * n ) ) ) ) , ∀ ( S : _ ) , ∀ ( _ : S = { x : ℝ | ( ∃ k : ℤ , ( ( x = k ) ∧ ( ( 1 ≤ ( abs k ) ) ∧ ( ( abs k ) ≤ n ) ) ) ) } ) , ∀ ( _ : ( ∀ k ∈ S , ( ( p ( 1 / k ) ) = ( k ^ 2 ) ) ) ) , ( ( { x : ℝ | ( ( x ≠ 0 ) ∧ ( ( p ( 1 / x ) ) = ( x ^ 2 ) ) ) } \ S ) = ( PutnamBench.putnam_2023_a2_solution n ) )
```

### `putnam_2023_a3` · `PutnamBench.putnam_2023_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( InfSet.sInf { r : ℝ | ( ( r > 0 ) ∧ ( ∃ f g : ( ℝ → ℝ ) , ( ( Differentiable ℝ f ) ∧ ( ( Differentiable ℝ g ) ∧ ( ( ∀ x : ℝ , ( ( ( abs ( ( deriv ( f : ℝ → _ ) ) x ) ) ≤ ( abs ( g x ) ) ) ∧ ( ( abs ( ( deriv ( g : ℝ → _ ) ) x ) ) ≤ ( abs ( f x ) ) ) ) ) ∧ ( ( ( f 0 ) > 0 ) ∧ ( ( ( g 0 ) = 0 ) ∧ ( ( f r ) = 0 ) ) ) ) ) ) ) ) } ) = PutnamBench.putnam_2023_a3_solution )
```

### `putnam_2023_a4` · `PutnamBench.putnam_2023_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( v : ( ( Fin ( 11 + 1 ) ) → ( EuclideanSpace ℝ ( Fin 3 ) ) ) ) , ∀ ( _ : ( ∃ g : ( _root_.LinearIsometryEquiv ( RingHom.id ℝ ) ( _root_.EuclideanSpace ℝ ( Fin 3 ) ) ( _root_.EuclideanSpace ℝ ( Fin 3 ) ) ) , ( ( g ∘ v ) = ( ( Inv.inv ( Real.sqrt ( 1 + ( ( ( 1 + ( Real.sqrt 5 ) ) / 2 ) ^ 2 ) ) ) ) • ( ( Equiv.symm ( WithLp.equiv 2 ( ( Fin 3 ) → ℝ ) ) ) ∘ ( ![ ( ![ 1 , ( ( 1 + ( Real.sqrt 5 ) ) / 2 ) , 0 ] ) , ( ![ ( - 1 ) , ( ( 1 + ( Real.sqrt 5 ) ) / 2 ) , 0 ] ) , ( ![ 1 , ( - ( ( 1 + ( Real.sqrt 5 ) ) / 2 ) ) , 0 ] ) , ( ![ ( - 1 ) , ( - ( ( 1 + ( Real.sqrt 5 ) ) / 2 ) ) , 0 ] ) , ( ![ ( ( 1 + ( Real.sqrt 5 ) ) / 2 ) , 0 , 1 ] ) , ( ![ ( ( 1 + ( Real.sqrt 5 ) ) / 2 ) , 0 , ( - 1 ) ] ) , ( ![ ( - ( ( 1 + ( Real.sqrt 5 ) ) / 2 ) ) , 0 , 1 ] ) , ( ![ ( - ( ( 1 + ( Real.sqrt 5 ) ) / 2 ) ) , 0 , ( - 1 ) ] ) , ( ![ 0 , 1 , ( ( 1 + ( Real.sqrt 5 ) ) / 2 ) ] ) , ( ![ 0 , ( - 1 ) , ( ( 1 + ( Real.sqrt 5 ) ) / 2 ) ] ) , ( ![ 0 , 1 , ( - ( ( 1 + ( Real.sqrt 5 ) ) / 2 ) ) ] ) , ( ![ 0 , ( - 1 ) , ( - ( ( 1 + ( Real.sqrt 5 ) ) / 2 ) ) ] ) ] ) ) ) ) ) ) , ∀ ( w : ( EuclideanSpace ℝ ( Fin 3 ) ) ) , ∀ ( ε : ℝ ) , ∀ ( _ : ( ε > 0 ) ) , ( ∃ a : ( ( Fin ( 11 + 1 ) ) → ℤ ) , ( ( Norm.norm ( ( ∑ ( i : Fin 12 ) , ( ( a i ) • ( v i ) ) ) - w ) ) < ε ) )
```

### `putnam_2023_a5` · `PutnamBench.putnam_2023_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { z : ℂ | ( ( ∑ k ∈ Finset.Icc 0 ( IRStatement.natSub ( 3 ^ 1010 ) 1 ) , ( ( ( - 2 ) ^ ( PutnamBench.num_ones ( Nat.digits 3 k ) ) ) * ( ( z + k ) ^ 2023 ) ) ) = 0 ) } = PutnamBench.putnam_2023_a5_solution )
```

### `putnam_2023_a6` · `PutnamBench.putnam_2023_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( valid : ( ( List ℕ ) → Prop ) ) , ∀ ( _ : ∀ ( g : ( List ℕ ) ) , ( valid g ↔ ( ( List.Nodup g ) ∧ ( ∀ i ∈ g , ( i ∈ ( Finset.Icc 1 ( List.length g ) ) ) ) ) ) ) , ∀ ( parity : ( ( List ℕ ) → ( ZMod 2 ) ) ) , ∀ ( _ : ( ∀ g : ( List ℕ ) , ( ( parity g ) = ( Finset.card ( Finset.filter ( fun i => ( ( Calculus.entryOrZero g i ) = ( i + 1 ) ) ) ( Finset.range ( List.length g ) ) ) ) ) ) ) , ∀ ( conforms : ( ∀ ( g : ( List ℕ ) ) ( s : ( ( List ℕ ) → ℕ ) ) , Prop ) ) , ∀ ( _ : ∀ ( g : ( List ℕ ) ) ( s : ( ( List ℕ ) → ℕ ) ) , ( ( conforms g s ) ↔ ( ∀ i : ℕ , ( ∀ ( _ : ( i < ( List.length g ) ) ) , ∀ ( _ : ( _root_.Odd i ) ) , ( ( Calculus.entry g i ) = ( s ( List.take i g ) ) ) ) ) ) ) , ∀ ( Q : ( ∀ ( s : ( ( List ℕ ) → ℕ ) ) , Prop ) ) , ∀ ( _ : ∀ ( s : ( ( List ℕ ) → ℕ ) ) , ( ( Q s ) ↔ ( ∀ g : ( List ℕ ) , ( ∀ ( _ : ( ( List.length g ) > 0 ) ) , ( ( s g ) ∈ g ) ) ) ) ) , ∀ ( winning : ( ∀ ( n : ℕ ) ( s : ( ( List ℕ ) → ℕ ) ) , Prop ) ) , ∀ ( _ : ∀ ( n : ℕ ) ( s : ( ( List ℕ ) → ℕ ) ) , ( ( winning n s ) ↔ ( ( Q s ) ∧ ( ∃ p : ( ZMod 2 ) , ( ∀ g : ( List ℕ ) , ( ∀ ( _ : ( List.length g = n ) ) , ∀ ( _ : ( valid g ) ) , ∀ ( _ : ( conforms g s ) ) , ( ( parity g ) = p ) ) ) ) ) ) ) , ( { n : ℕ | ( ( 0 < n ) ∧ ( ∃ s : ( ( List ℕ ) → ℕ ) , ( winning n s ) ) ) } = PutnamBench.putnam_2023_a6_solution )
```

### `putnam_2024_a1` · `PutnamBench.putnam_2024_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { n : ℕ | ( ( 0 < n ) ∧ ( ∃ a b c : ℕ , ( ( a > 0 ) ∧ ( b > 0 ) ∧ ( c > 0 ) ∧ ( ( ( 2 * ( a ^ n ) ) + ( 3 * ( b ^ n ) ) ) = ( 4 * ( c ^ n ) ) ) ) ) ) } = PutnamBench.putnam_2024_a1_solution )
```

### `putnam_2024_a2` · `PutnamBench.putnam_2024_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { p : ( Polynomial ℝ ) | ( ∃ q : ( Polynomial ℝ ) , ( ∀ x : ℝ , ( ( ( p ( p x ) ) - x ) = ( ( ( ( p x ) - x ) ^ 2 ) * ( q x ) ) ) ) ) } = PutnamBench.putnam_2024_a2_solution )
```

### `putnam_2024_a3` · `PutnamBench.putnam_2024_a3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( S : _ ) , ∀ ( _ : S = { T : ( ( ℕ × ℕ ) → ℕ ) | ( ( Set.BijOn T ( SProd.sprod ( SetLike.coe ( Finset.Icc 1 3 ) ) ( SetLike.coe ( Finset.Icc 1 2024 ) ) ) ( SetLike.coe ( Finset.Icc 1 6072 ) ) ) ∧ ( ( ∀ j ∈ ( Finset.Icc 1 2024 ) , ( _root_.StrictMonoOn ( fun i => ( T ( i , j ) ) ) ( Set.Icc ( 1 : ℕ ) 3 ) ) ) ∧ ( ( ∀ i ∈ ( Finset.Icc 1 3 ) , ( _root_.StrictMonoOn ( fun j => ( T ( i , j ) ) ) ( Calculus.numbersFrom 1 2024 ) ) ) ∧ ( ∀ x : ( ℕ × ℕ ) , ( ∀ ( _ : ( x ∉ ( SProd.sprod ( Finset.Icc 1 3 ) ( Finset.Icc 1 2024 ) ) ) ) , ( ( T x ) = 0 ) ) ) ) ) ) } ) , ( ( ∃ a : ℕ , ( ( a ∈ ( Finset.Icc 1 3 ) ) ) ∧ ( ( ∃ b : ℕ , ( ( b ∈ ( Finset.Icc 1 2024 ) ) ) ∧ ( ( ∃ c : ℕ , ( ( c ∈ ( Finset.Icc 1 3 ) ) ) ∧ ( ( ∃ d ∈ ( Finset.Icc 1 2024 ) , ( ( ( ( 1 / 3 ) : ℚ ) ≤ ( ( ( Set.ncard { T ∈ S | ( ( T ( a , b ) ) < ( T ( c , d ) ) ) } ) / ( Set.ncard S ) ) : ℚ ) ) ∧ ( ( ( ( Set.ncard { T ∈ S | ( ( T ( a , b ) ) < ( T ( c , d ) ) ) } ) / ( Set.ncard S ) ) : ℚ ) ≤ ( ( 2 / 3 ) : ℚ ) ) ) ) ) ) ) ) ) ) ) ↔ PutnamBench.putnam_2024_a3_solution
```

### `putnam_2024_a4` · `PutnamBench.putnam_2024_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( { p : ℕ | ( ( Nat.Prime p ) ∧ ( ( 5 < p ) ∧ ( ∃ a r : ℤ , ( ( 1 ≤ r ) ∧ ( r ≤ ( p - 1 ) ) ∧ ( ∃ e : ( ℕ → ℕ ) , ( ( Set.BijOn e ( Calculus.numbersFrom 0 ( IRStatement.natSub p 5 ) ) ( Calculus.numbersFrom 0 ( IRStatement.natSub p 5 ) ) ) ∧ ( ∀ ( n : ℕ ) , ( ( 1 ≤ n ) ∧ ( n ≤ ( IRStatement.natSub p 5 ) ) ) → ( ( p : ℤ ) ∣ ( ( ( a ^ ( e n ) ) - ( a ^ ( e ( IRStatement.natSub n 1 ) ) ) ) - r ) ) ) ) ) ) ) ) ) } = PutnamBench.putnam_2024_a4_solution )
```

### `putnam_2024_a5` · `PutnamBench.putnam_2024_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( intersects : ( ∀ ( r : ℝ ) ( P Q : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , Prop ) ) , ∀ ( _ : ∀ ( r : ℝ ) ( P Q : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ( ( intersects r P Q ) ↔ ( ( ( SetLike.coe ( _root_.affineSpan ℝ { P , Q } ) ) ∩ ( Metric.sphere ( !₂[ r , 0 ] ) 1 ) ) ≠ ∅ ) ) ) , ∀ ( ProbIntersect : ( ℝ → ENNReal ) ) , ∀ ( _ : ( ∀ r : ℝ , ( ( ProbIntersect r ) = ( Calculus.vol { ( a , b ) : ( ℝ × ℝ ) | ( ( a ∈ ( Set.Icc ( 0 : ℝ ) 1 ) ) ∧ ( b ∈ ( Set.Icc ( 0 : ℝ ) 1 ) ) ∧ ( intersects r ( !₂[ ( 9 * ( Real.cos ( ( 2 * Real.pi ) * a ) ) ) , ( 9 * ( Real.sin ( ( 2 * Real.pi ) * a ) ) ) ] ) ( !₂[ ( 9 * ( Real.cos ( ( 2 * Real.pi ) * b ) ) ) , ( 9 * ( Real.sin ( ( 2 * Real.pi ) * b ) ) ) ] ) ) ) } ) ) ) ) , ( { r ∈ ( Set.Icc ( 0 : ℝ ) 8 ) | ( ( ProbIntersect r ) = ( _root_.iInf ( fun ( x : ℝ ) => ( _root_.iInf ( fun ( h : ( Membership.mem ( Set.Icc ( 0 : ℝ ) 8 ) x ) ) => ( ProbIntersect x ) ) ) ) ) ) } = PutnamBench.putnam_2024_a5_solution )
```

### `putnam_2024_a6` · `PutnamBench.putnam_2024_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( c : ( ℕ → ℝ ) ) , ∀ ( n : ℕ ) , ∀ ( _ : ( ∀ᶠ ( x : ℝ ) in nhds 0 , ( HasSum ( fun ( k : ℕ ) => ( ( ( c k ) * ( x ^ k ) ) : ℝ ) ) ( ( ( 1 - ( 3 * x ) ) - ( Real.sqrt ( ( 1 - ( 14 * x ) ) + ( 9 * ( x ^ 2 ) ) ) ) ) / 4 ) ) ) ) , ∀ ( _ : ( 0 < n ) ) , ( ( Matrix.det ( Matrix.of ( fun ( i : ( Fin n ) ) => ( fun ( j : ( Fin n ) ) => ( c ( ( i + j ) + 1 ) ) ) ) ) ) = ( PutnamBench.putnam_2024_a6_solution n ) )
```

### `putnam_2025_a1` · `PutnamBench.putnam_2025_a1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m n : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ k : ℕ , ( 0 < ( m k ) ) ) ) , ∀ ( _ : ( ∀ k : ℕ , ( 0 < ( n k ) ) ) ) , ∀ ( _ : ( ( m 0 ) ≠ ( n 0 ) ) ) , ∀ ( _ : ( ∀ k : ℕ , ∀ ( _ : ( 0 < k ) ) , ( Nat.Coprime ( m k ) ( n k ) ) ) ) , ∀ ( _ : ( ∀ k : ℕ , ( ( ( ( m ( k + 1 ) ) / ( n ( k + 1 ) ) ) : ℚ ) = ( ( ( ( 2 * ( m k ) ) + 1 ) / ( ( 2 * ( n k ) ) + 1 ) ) : ℚ ) ) ) ) , ( Set.Finite { k : ℕ | ( ¬ ( Nat.Coprime ( ( 2 * ( m k ) ) + 1 ) ( ( 2 * ( n k ) ) + 1 ) ) ) } )
```

### `putnam_2025_a2` · `PutnamBench.putnam_2025_a2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( a b : ℝ ) , ( ( a , b ) = PutnamBench.putnam_2025_a2_solution ) ↔ ( ( ( IsGreatest { a' : ℝ | ( ∀ x ∈ ( Set.Icc ( 0 : ℝ ) Real.pi ) , ( ( ( a' * x ) * ( Real.pi - x ) ) ≤ ( Real.sin x ) ) ) } a ) ∧ ( IsLeast { b' : ℝ | ( ∀ x ∈ ( Set.Icc ( 0 : ℝ ) Real.pi ) , ( ( Real.sin x ) ≤ ( ( b' * x ) * ( Real.pi - x ) ) ) ) } b ) ) )
```

### `putnam_2025_a4` · `PutnamBench.putnam_2025_a4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsLeast { k : ℕ | ( ∃ A : ( ( Fin ( 2024 + 1 ) ) → ( Matrix ( Fin k ) ( Fin k ) ℝ ) ) , ( ∀ ( i j : ( Fin ( 2024 + 1 ) ) ) , ( ∀ ( _ : ( i ≤ j ) ) , ( ( ( ( A i ) * ( A j ) ) = ( ( A j ) * ( A i ) ) ) ↔ ( ( IRStatement.natSub j i ) ∈ { 0 , 1 , 2024 } ) ) ) ) ) } PutnamBench.putnam_2025_a4_solution )
```

### `putnam_2025_a5` · `PutnamBench.putnam_2025_a5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : 1 ≤ n ) , ∀ ( s : ( ( Fin n ) → ( Units ℤ ) ) ) , ( ∀ ( t : ( ( Fin n ) → ( Units ℤ ) ) ) , ( ( PutnamBench.f n t ) ≤ ( PutnamBench.f n s ) ) ) ↔ ( s ∈ ( PutnamBench.putnam_2025_a5_solution n ) )
```

### `putnam_2025_a6` · `PutnamBench.putnam_2025_a6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k : ℕ ) , ∀ ( _ : 1 ≤ k ) , let K := ( PutnamBench.b ( 2 ^ ( k + 1 ) ) ) ; ( ( ( 2 ^ ( ( 2 * k ) + 2 ) ) ∣ ( K - ( 2 * ( PutnamBench.b ( 2 ^ k ) ) ) ) ) ∧ ( ¬ ( ( 2 ^ ( ( 2 * k ) + 3 ) ) ∣ ( K - ( 2 * ( PutnamBench.b ( 2 ^ k ) ) ) ) ) ) )
```

Grammar regression for Decade2020A: 3193/3193 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.

## Decade2020B

SHA-256 of the checked page: `0eaece7a2614b4de278131c7d998a10fbc393f8bdfb2757b8f3a5dec95a11c58`
SHA-256 of the Lean files that declare its statements: `57f36ff24755860d4d949c2887b9629aa33ffd71c6fc3949231b3c329c634d32`

### `putnam_2020_b1` · `PutnamBench.putnam_2020_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( d : ( ℕ → ℕ ) ) , ∀ ( S : ℤ ) , ∀ ( _ : ( d = ( fun ( n : ℕ ) => ( ∑ ( i : Fin ( List.length ( Nat.digits 2 n ) ) ) , ( Calculus.entryOrZero ( Nat.digits 2 n ) i ) ) ) ) ) , ∀ ( _ : ( S = ( ∑ ( k : ↥ ( Calculus.numbersFrom 1 2020 ) ) , ( ( ( - 1 ) ^ ( d k ) ) * ( ( k : ℤ ) ^ 3 ) ) ) ) ) , ( ( S % 2020 ) = PutnamBench.putnam_2020_b1_solution )
```

### `putnam_2020_b4` · `PutnamBench.putnam_2020_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( V : ( ℕ → ( Set ( ℕ → ℤ ) ) ) ) , ∀ ( q : ( ℕ → ( ( ℕ → ℤ ) → ℝ ) ) ) , ∀ ( M : ( ℕ → ℝ ) ) , ∀ ( _ : ( V = ( fun ( n : ℕ ) => { s : ( ℕ → ℤ ) | ( ( ( s 0 ) = 0 ) ∧ ( ( ∀ ( j : ℕ ) , ( 2 * n ) ≤ j → ( ( s j ) = 0 ) ) ∧ ( ∀ ( j : ℕ ) , ( ( 1 ≤ j ) ∧ ( j ≤ ( 2 * n ) ) ) → ( ( abs ( ( s j ) - ( s ( IRStatement.natSub j 1 ) ) ) ) = 1 ) ) ) ) } ) ) ) , ∀ ( _ : ( q = ( fun ( n : ℕ ) ( s : ( ℕ → ℤ ) ) => ( 1 + ( ∑ j ∈ Finset.Icc 1 ( IRStatement.natSub ( 2 * n ) 1 ) , ( 3 ^ ( s j ) ) ) ) ) ) ) , ∀ ( _ : ( M = ( fun ( n : ℕ ) => ( ( ∑' ( v : ↥ ( V n ) ) , ( 1 / ( q n v ) ) ) / ( Set.ncard ( V n ) ) ) ) ) ) , ( ( M 2020 ) = PutnamBench.putnam_2020_b4_solution )
```

### `putnam_2020_b5` · `PutnamBench.putnam_2020_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( z : ( ( Fin ( 3 + 1 ) ) → ℂ ) ) , ∀ ( _ : ( ∀ n : ( Fin ( 3 + 1 ) ) , ( ( Norm.norm ( z n ) ) = 1 ) ) ) , ∀ ( _ : ( ∀ n : ( Fin ( 3 + 1 ) ) , ( ( z n ) ≠ 1 ) ) ) , ( ( ( ( ( ( 3 - ( z 0 ) ) - ( z 1 ) ) - ( z 2 ) ) - ( z 3 ) ) + ( ( ( ( z 0 ) * ( z 1 ) ) * ( z 2 ) ) * ( z 3 ) ) ) ≠ 0 )
```

### `putnam_2020_b6` · `PutnamBench.putnam_2020_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ( ( ( ∑ k ∈ Finset.Icc ( 1 : ℕ ) n , ( ( - 1 ) ^ ( Int.floor ( k * ( ( Real.sqrt 2 ) - 1 ) ) ) ) ) : ℝ ) ≥ ( 0 : ℝ ) )
```

### `putnam_2021_b2` · `PutnamBench.putnam_2021_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsGreatest { S : ℝ | ( ∃ a : ( PNat → ℝ ) , ( ( ( ∑' ( k : PNat ) , ( a k ) ) = 1 ) ∧ ( ( ∀ k : PNat , ( 0 ≤ ( a k ) ) ) ∧ ( S = ( ∑' ( n : PNat ) , ( ( n / ( 2 ^ ( n : ℕ ) ) ) * ( ( ∏ k ∈ Finset.Icc ( 1 : PNat ) n , ( a k ) ) ^ ( 1 / ( n : ℝ ) ) ) ) ) ) ) ) ) } PutnamBench.putnam_2021_b2_solution )
```

### `putnam_2021_b3` · `PutnamBench.putnam_2021_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( ρ : ( ( ( EuclideanSpace ℝ ( Fin 2 ) ) → ℝ ) → ( EuclideanSpace ℝ ( Fin 2 ) ) → ℝ ) ) , ∀ ( _ : ( ∀ h : ( ( EuclideanSpace ℝ ( Fin 2 ) ) → ℝ ) , ( ∀ p : ( EuclideanSpace ℝ ( Fin 2 ) ) , ( ( ρ h p ) = ( ( ( p 1 ) * ( ( deriv ( ( fun x' => ( h ( !₂[ x' , ( p 1 ) ] ) ) ) : ℝ → _ ) ) ( p 0 ) ) ) - ( ( p 0 ) * ( ( deriv ( ( fun y' => ( h ( !₂[ ( p 0 ) , y' ] ) ) ) : ℝ → _ ) ) ( p 1 ) ) ) ) ) ) ) ) , ( ∀ ( h : ( ( EuclideanSpace ℝ ( Fin 2 ) ) → ℝ ) ) , ∀ ( _ : ( ContDiff ℝ 2 h ) ) , ∀ ( d : ℝ ) , ∀ ( _ : ( d > 0 ) ) , ∀ ( r : ℝ ) , ∀ ( _ : ( r > 0 ) ) , ∀ ( _ : ( d > r ) ) , ( ∃ c : ( EuclideanSpace ℝ ( Fin 2 ) ) , ( ( ( Dist.dist c 0 ) = d ) ∧ ( ( Calculus.integralOver ( Metric.ball c r ) ( fun p => ( ρ h p ) ) ) = 0 ) ) ) ) ↔ PutnamBench.putnam_2021_b3_solution
```

### `putnam_2021_b4` · `PutnamBench.putnam_2021_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( F : ( ℕ → ℕ ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ( F ( n + 2 ) ) = ( ( F ( n + 1 ) ) + ( F n ) ) ) ) ) , ∀ ( _ : ( ( ( F 0 ) = 0 ) ∧ ( ( F 1 ) = 1 ) ) ) , ∀ ( m : ℕ ) , ∀ ( _ : ( m > 2 ) ) , ( ∃ p : ℕ , ( ( ( ∏ ( k : ↥ ( Set.Icc 1 ( IRStatement.natSub ( F m ) 1 ) ) ) , ( ( k : ℕ ) ^ ( k : ℕ ) ) ) % ( F m ) ) = ( F p ) ) )
```

### `putnam_2021_b5` · `PutnamBench.putnam_2021_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 1 ) ) , ∀ ( veryodd : ( ∀ ( A : ( Matrix ( Fin n ) ( Fin n ) ℤ ) ) , Prop ) ) , ∀ ( _ : ∀ ( A : ( Matrix ( Fin n ) ( Fin n ) ℤ ) ) , ( ( veryodd A ) ↔ ( ∀ ( m : ℕ ) , ( ( 1 ≤ m ) ∧ ( m ≤ n ) ) → ( ∀ reind : ( ( Fin m ) → ( Fin n ) ) , ( ∀ ( _ : ( Function.Injective reind ) ) , ( _root_.Odd ( Matrix.det ( Matrix.submatrix A reind reind ) ) ) ) ) ) ) ) , ∀ ( A : ( Matrix ( Fin n ) ( Fin n ) ℤ ) ) , ∀ ( _ : ( veryodd A ) ) , ∀ ( k : ℕ ) , ∀ ( _ : ( k ≥ 1 ) ) , ( veryodd ( A ^ k ) )
```

### `putnam_2022_b1` · `PutnamBench.putnam_2022_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( P : ( Polynomial ℤ ) ) , ∀ ( b : ( ℕ → ℝ ) ) , ∀ ( _ : ( ( Polynomial.coeff P 0 ) = 0 ) ) , ∀ ( _ : ( _root_.Odd ( Polynomial.coeff P 1 ) ) ) , ∀ ( _ : ( ∀ x : ℝ , ( HasSum ( fun ( i : ℕ ) => ( ( ( b i ) * ( x ^ i ) ) : ℝ ) ) ( Real.exp ( P x ) ) ) ) ) , ∀ ( k : ℕ ) , ( ( b k ) ≠ 0 )
```

### `putnam_2022_b2` · `PutnamBench.putnam_2022_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( P : ( ∀ ( S : ( Finset ( ( Fin 3 ) → ℝ ) ) ) , Prop ) ) , ∀ ( _ : ∀ ( S : ( Finset ( ( Fin 3 ) → ℝ ) ) ) , ( ( P S ) ↔ ( S = { u : ( ( Fin 3 ) → ℝ ) | ( ∃ v w : ( ↥ S ) , ( u = ( _root_.crossProduct v w ) ) ) } ) ) ) , ( ( ( 0 < n ) ) ∧ ( ( ∃ S : ( Finset ( ( Fin 3 ) → ℝ ) ) , ( ( ( Finset.card S ) = n ) ∧ ( P S ) ) ) ) ) ↔ ( n ∈ PutnamBench.putnam_2022_b2_solution )
```

### `putnam_2022_b3` · `PutnamBench.putnam_2022_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( recolor : ( ∀ ( isred : ( ℝ → Prop ) ) ( d : ℝ ) , Prop ) ) , ∀ ( _ : ∀ ( isred : ( ℝ → Prop ) ) ( d : ℝ ) , ( ( recolor isred d ) ↔ ( ∃ p q : ℝ , ( ( p > 0 ) ∧ ( q > 0 ) ∧ ( ( p < q ) ∧ ( ( ( ( isred p ) ) = ( ( isred q ) ) ) ∧ ( ( q - p ) = d ) ) ) ) ) ) ) , ( ∀ ( isred : ( ℝ → Prop ) ) , depends_only% [ recolor , isred ] ( ∃ k : ℕ , ∀ ( p : ℝ ) , ∀ ( _ : ( p > 0 ) ) , ( Nat.iterate recolor k isred p ) ) ) ↔ PutnamBench.putnam_2022_b3_solution
```

### `putnam_2022_b4` · `PutnamBench.putnam_2022_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( _ : ( n ≥ 4 ) ) , ∀ ( ap3 : ( ℝ → ℝ → ℝ → Prop ) ) , ∀ ( xprog : ( ( ℕ → ℝ ) → Prop ) ) , ∀ ( _ : ( ∀ ( x0 x1 x2 : ℝ ) , ( ( ap3 x0 x1 x2 ) ↔ ( ∀ ( o0 o1 o2 : ℝ ) , ( ∀ ( _ : ( ( o0 < o1 ) ∧ ( o1 < o2 ) ∧ ( { o0 , o1 , o2 } = { x0 , x1 , x2 } ) ) ) , ( ( o1 - o0 ) = ( o2 - o1 ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ x : ( ℕ → ℝ ) , ( ( xprog x ) ↔ ( ( ∀ ( i j : ( Fin n ) ) , ( ∀ ( _ : ( ( i : ℕ ) ≠ j ) ) , ( ( x i ) ≠ ( x j ) ) ) ) ∧ ( ∀ i : ( Fin n ) , ( ap3 ( x i ) ( x ( ( i + 1 ) % n ) ) ( x ( ( i + 2 ) % n ) ) ) ) ) ) ) ) , ( ( ∃ x : ( ℕ → ℝ ) , ( xprog x ) ) ) ↔ ( n ∈ PutnamBench.putnam_2022_b4_solution )
```

### `putnam_2022_b5` · `PutnamBench.putnam_2022_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ℝ ) , ∀ ( Xset : ( ( n : ℕ ) → ( Set ( ( Fin n ) → ℤ ) ) ) ) , ∀ ( Xprob : ( ( n : ℕ ) → ( ( ( Fin n ) → ℤ ) → ℝ ) ) ) , ∀ ( P : ( ( n : ℕ ) → ( ℤ → ( ( Fin n ) → ℤ ) → ℝ ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n > 0 ) ) , ( ( Xset n ) = { X : ( ( Fin n ) → ℤ ) | ( ∀ i : ( Fin n ) , ( ( ( X i ) = 1 ) ∨ ( ( ( X i ) = ( - 1 ) ) ∨ ( ( X i ) = 0 ) ) ) ) } ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n > 0 ) ) , ( ∀ X : ( ( Fin n ) → ℤ ) , ( ( Xprob n X ) = ( ∏ ( i : Fin n ) , ( if ir_h : ( ( ( X i ) = 1 ) ∨ ( ( X i ) = ( - 1 ) ) ) then p else ( 1 - ( 2 * p ) ) ) ) ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n > 0 ) ) , ( ∀ b : ℤ , ( ∀ a : ( ( Fin n ) → ℤ ) , ( ( P n b a ) = ( ∑' ( X : ↥ { X' ∈ ( Xset n ) | ( ( ∑ ( i : Fin n ) , ( ( a i ) * ( X' i ) ) ) = b ) } ) , ( Xprob n X ) ) ) ) ) ) ) , ( ( ( 0 ≤ p ) ) ∧ ( ( ( p ≤ ( 1 / 2 ) ) ) ∧ ( ∀ ( n : ℕ ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( b : ℤ ) , ∀ ( a : ( ( Fin n ) → ℤ ) ) , ( ( P n 0 a ) ≥ ( P n b a ) ) ) ) ) ↔ ( p ∈ PutnamBench.putnam_2022_b5_solution )
```

### `putnam_2022_b6` · `PutnamBench.putnam_2022_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ( ↥ ( Set.Ioi ( 0 : ℝ ) ) ) → ( ↥ ( Set.Ioi ( 0 : ℝ ) ) ) ) ) , ∀ ( _ : ( _root_.Continuous f ) ) , ( ( ∃ fr : ( ℝ → ℝ ) , ( ( ∀ x : ( ↥ ( Set.Ioi ( 0 : ℝ ) ) ) , ( ( fr x ) = ( f x ) ) ) ) ∧ ( ( ∀ ( x y : ( ↥ ( Set.Ioi ( 0 : ℝ ) ) ) ) , ( ( ( fr ( x * ( fr y ) ) ) + ( fr ( y * ( fr x ) ) ) ) = ( 1 + ( fr ( x + y ) ) ) ) ) ) ) ) ↔ ( f ∈ PutnamBench.putnam_2022_b6_solution )
```

### `putnam_2023_b1` · `PutnamBench.putnam_2023_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m n : ℕ ) , ∀ ( initcoins : ( ℕ → ( ℕ → Bool ) ) ) , ∀ ( _ : @Eq ( ℕ → ( ℕ → Bool ) ) initcoins ( fun i j => ( if ir_h : ( ( i ≤ ( IRStatement.natSub m 2 ) ) ∧ ( j ≤ ( IRStatement.natSub n 2 ) ) ) then Bool.true else Bool.false ) ) ) , ∀ ( move : ( ∀ ( coins1 coins2 : ( ℕ → ( ℕ → Bool ) ) ) , Prop ) ) , ∀ ( _ : ∀ ( coins1 coins2 : ( ℕ → ( ℕ → Bool ) ) ) , ( ( move coins1 coins2 ) ↔ ( ∃ i j : ℕ , ( ( i < ( IRStatement.natSub m 1 ) ) ∧ ( ( j < ( IRStatement.natSub n 1 ) ) ∧ ( ( ( coins1 i j ) = Bool.true ) ∧ ( ( ( Bool.not ( coins1 ( i + 1 ) j ) ) = Bool.true ) ∧ ( ( ( Bool.not ( coins1 i ( j + 1 ) ) ) = Bool.true ) ∧ ( ( ( Bool.not ( coins1 ( i + 1 ) ( j + 1 ) ) ) = Bool.true ) ∧ ( ( ( Bool.not ( coins2 i j ) ) = Bool.true ) ∧ ( ( ( Bool.not ( coins2 ( i + 1 ) j ) ) = Bool.true ) ∧ ( ( ( Bool.not ( coins2 i ( j + 1 ) ) ) = Bool.true ) ∧ ( ( ( coins2 ( i + 1 ) ( j + 1 ) ) = Bool.true ) ∧ ( ∀ ( i' j' : ℕ ) , ( ∀ ( _ : ( ( ( i' , j' ) ≠ ( i , j ) ) ∧ ( ( ( i' , j' ) ≠ ( ( i + 1 ) , j ) ) ∧ ( ( ( i' , j' ) ≠ ( i , ( j + 1 ) ) ) ∧ ( ( i' , j' ) ≠ ( ( i + 1 ) , ( j + 1 ) ) ) ) ) ) ) , ( ( coins1 i' j' ) = ( coins2 i' j' ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) ) , ∀ ( legal : ( ( List ( ℕ → ( ℕ → Bool ) ) ) → Prop ) ) , ∀ ( _ : ∀ ( seq : ( List ( ℕ → ( ℕ → Bool ) ) ) ) , ( legal seq ↔ ( ( ( List.length seq ) ≥ 1 ) ∧ ( ( ( GetElem?.getElem! seq 0 ) = initcoins ) ∧ ( ∀ ( i : ℕ ) , i < ( IRStatement.natSub ( List.length seq ) 1 ) → ( move ( GetElem?.getElem! seq i ) ( GetElem?.getElem! seq ( i + 1 ) ) ) ) ) ) ) ) , ∀ ( _ : ( ( m > 1 ) ∧ ( n > 1 ) ) ) , ( ( Set.encard { config : ( ℕ → ( ℕ → Bool ) ) | ( ∃ seq : ( List ( ℕ → ( ℕ → Bool ) ) ) , ( ( legal seq ) ∧ ( config = ( List.getLast! seq ) ) ) ) } ) = ( PutnamBench.putnam_2023_b1_solution m n ) )
```

### `putnam_2023_b2` · `PutnamBench.putnam_2023_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( InfSet.sInf { x : ℕ | ( ∃ n : ℕ , ( ( n > 0 ) ∧ ( ( List.sum ( Nat.digits 2 ( 2023 * n ) ) ) = x ) ) ) } ) = PutnamBench.putnam_2023_b2_solution )
```

### `putnam_2023_b4` · `PutnamBench.putnam_2023_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( tne : ( ℕ → ( ( ℕ → ℝ ) → ( Set ℝ ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ( ∀ ts : ( ℕ → ℝ ) , ( ( tne n ts ) = { t : ℝ | ( ( t > ( ts 0 ) ) ∧ ( ∀ i : ( Fin n ) , ( t ≠ ( ts ( i + 1 ) ) ) ) ) } ) ) ) ) , ( _root_.IsLeast { r : ℝ | ( ( 0 ≤ r ) ∧ ( ∃ n : ℕ , ∃ ts : ( ℕ → ℝ ) , ∃ f : ( ℝ → ℝ ) , ( ( ∀ k : ( Fin n ) , ( ( ts ( k + 1 ) ) ≥ ( ( ts k ) + 1 ) ) ) ∧ ( ( _root_.ContinuousOn f ( Set.Ici ( ( ts 0 ) : ℝ ) ) ) ∧ ( ( ContDiffOn ℝ 1 f ( tne n ts ) ) ∧ ( ( DifferentiableOn ℝ ( _root_.derivWithin f ( tne n ts ) ) ( tne n ts ) ) ∧ ( ( ( f ( ts 0 ) ) = 0.5 ) ∧ ( ( ∀ k : ( Fin ( n + 1 ) ) , ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( _root_.derivWithin f ( tne n ts ) x ) : ℝ ) ) ( nhdsWithin ( ts k ) { x : ℝ | x > ( ts k ) } ) ( nhds 0 ) ) ) ∧ ( ( ∀ k : ( Fin n ) , ( ∀ ( t : ℝ ) , ( ( ( ts k ) < t ) ∧ ( t < ( ts ( k + 1 ) ) ) ) → ( ( _root_.iteratedDerivWithin 2 f ( tne n ts ) t ) = ( k + 1 ) ) ) ) ∧ ( ( ∀ t : ℝ , ∀ ( _ : ( t > ( ts n ) ) ) , ( ( _root_.iteratedDerivWithin 2 f ( tne n ts ) t ) = ( n + 1 ) ) ) ∧ ( ( f ( ( ts 0 ) + r ) ) = 2023 ) ) ) ) ) ) ) ) ) ) ) } PutnamBench.putnam_2023_b4_solution )
```

### `putnam_2023_b5` · `PutnamBench.putnam_2023_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ( n ∈ PutnamBench.putnam_2023_b5_solution ) ↔ ( ( ( 0 < n ) ) ∧ ( ∀ ( m : ℤ ) , ∀ ( _ : ( _root_.IsRelPrime m n ) ) , depends_only% [ n , m ] ( ∃ p : ( Equiv.Perm ( Fin n ) ) , ∀ ( k : ( Fin n ) ) , ( Int.ModEq n ( ( p ( p k ) ) + 1 ) ( m * ( k + 1 ) ) ) ) ) )
```

### `putnam_2023_b6` · `PutnamBench.putnam_2023_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( S : ( Matrix ( Fin n ) ( Fin n ) ℤ ) ) , ∀ ( _ : ( n > 0 ) ) , ∀ ( _ : ( ∀ ( i j : ( Fin n ) ) , ( ( S i j ) = ( ∑' ( a : ℕ ) , ( ∑' ( b : ℕ ) , ( if ir_h : ( ( ( ( a * ( i + 1 ) ) + ( b * ( j + 1 ) ) ) : ℤ ) = ( n : ℤ ) ) then 1 else 0 ) ) ) ) ) ) , ( ( Matrix.det S ) = ( PutnamBench.putnam_2023_b6_solution n ) )
```

### `putnam_2024_b1` · `PutnamBench.putnam_2024_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( grid : ( ( n : ℕ ) → ( ℕ → ( ( Fin n ) → ( Fin n ) → ℤ ) ) ) ) , ∀ ( _ : ( ∀ ( n k : ℕ ) , ( ∀ ( i j : ( Fin n ) ) , ( ( grid n k i j ) = ( ( ( Fin.succ i ) + ( Fin.succ j ) ) - k ) ) ) ) ) , ∀ ( valid : ( ∀ ( n k : ℕ ) , Prop ) ) , ∀ ( _ : ∀ ( n k : ℕ ) , ( ( valid n k ) ↔ ( ( n > 0 ) ∧ ( k > 0 ) ∧ ( ∃ f : ( ( Fin n ) → ( Fin n ) ) , ( ( Function.Injective f ) ∧ ( ( Set.range ( fun i => ( grid n k i ( f i ) ) ) ) = ( Calculus.numbersFrom 1 ( n : ℤ ) ) ) ) ) ) ) ) , ( { ( n , k ) : ( ℕ × ℕ ) | ( valid n k ) } = PutnamBench.putnam_2024_b1_solution )
```

### `putnam_2024_b3` · `PutnamBench.putnam_2024_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( r : ( PNat → ℝ ) ) , ∀ ( _ : ( ( _root_.StrictMono r ) ∧ ( ( ∀ ( x : ℝ ) , ( ( 0 < x ) ∧ ( x < ( r 1 ) ) ) → ( ( Real.tan x ) ≠ x ) ) ∧ ( ∀ n : PNat , ( ( 0 < ( r n ) ) ∧ ( ( ( Real.tan ( r n ) ) = ( r n ) ) ∧ ( ∀ ( x : ℝ ) , ( ( ( r n ) < x ) ∧ ( x < ( r ( n + 1 ) ) ) ) → ( ( Real.tan x ) ≠ x ) ) ) ) ) ) ) ) , ∀ ( n : PNat ) , ( ( 0 < ( ( ( r ( n + 1 ) ) - ( r n ) ) - Real.pi ) ) ∧ ( ( ( ( r ( n + 1 ) ) - ( r n ) ) - Real.pi ) < ( 1 / ( ( ( n ^ 2 ) + n ) * Real.pi ) ) ) )
```

### `putnam_2024_b4` · `PutnamBench.putnam_2024_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( «Ω» : Type _ ) [ MeasureTheory.MeasureSpace «Ω» ] , let K := ( ir_named% MeasureTheory.MeasureSpace.volume [α] «Ω» ) ; ∀ [ MeasureTheory.IsProbabilityMeasure K ] , ∀ ( m a : ( ℕ → ( ℕ → ( «Ω» → ℤ ) ) ) ) , ∀ ( _ : ( ∀ n : ℕ , ∀ ( _ : ( n > 0 ) ) , ( ( a n 0 ) = 1 ) ) ) , ∀ ( _ : ( ∀ ( n k : ℕ ) , ( ∀ ( _ : ( 0 < n ) ) , ( MeasureTheory.pdf.IsUniform ( m n k ) ( Calculus.numbersFrom 1 n ) K ( ProbabilityTheory.uniformOn ( Calculus.numbersFrom 1 n ) ) ) ) ) ) , ∀ ( _ : ( ∀ ( n k : ℕ ) , ( ∀ «ω» : «Ω» , ( ∀ ( _ : ( 0 < n ) ) , ( ( a n ( k + 1 ) «ω» ) = ( if ir_h : ( ( m n k «ω» ) > ( a n k «ω» ) ) then ( ( a n k «ω» ) + 1 ) else ( if ir_h : ( ( m n k «ω» ) = ( a n k «ω» ) ) then ( a n k «ω» ) else ( ( a n k «ω» ) - 1 ) ) ) ) ) ) ) ) , ∀ ( _ : ( ProbabilityTheory.iIndepFun ( Function.uncurry m ) K ) ) , ( Filter.Tendsto ( fun ( n : ℕ ) => ( ( ( MeasureTheory.integral K ( fun ( «ω» : «Ω» ) => ( ( a n n «ω» ) : ℝ ) ) ) / n ) : ℝ ) ) Filter.atTop ( nhds PutnamBench.putnam_2024_b4_solution ) )
```

### `putnam_2024_b6` · `PutnamBench.putnam_2024_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( F : ( ℝ → ℝ → ℝ ) ) , ∀ ( c : ℝ ) , ∀ ( _ : ( ∀ ( a x : ℝ ) , ( ∀ ( _ : ( x ∈ ( Set.Ico ( 0 : ℝ ) 1 ) ) ) , ( HasSum ( fun ( n : ℕ ) => ( ( ( ( ( n + 1 ) ^ a ) * ( Real.exp ( 2 * ( n + 1 ) ) ) ) * ( x ^ ( ( n + 1 ) ^ 2 ) ) ) : ℝ ) ) ( F a x ) ) ) ) ) , ( ( ∀ ( a : ℝ ) , ∀ ( _ : ( a < c ) ) , ( Filter.Tendsto ( fun ( x : ℝ ) => ( ( ( F a x ) * ( Real.exp ( ( - 1 ) / ( 1 - x ) ) ) ) : ℝ ) ) ( nhdsWithin 1 { x : ℝ | x < 1 } ) ( nhds 0 ) ) ) ∧ ( ∀ ( a : ℝ ) , ∀ ( _ : ( a > c ) ) , ( Filter.Tendsto ( fun x => ( ( F a x ) * ( Real.exp ( ( - 1 ) / ( 1 - x ) ) ) ) ) ( _root_.nhdsWithin 1 ( Set.Iio 1 ) ) Filter.atTop ) ) ) ↔ ( c = PutnamBench.putnam_2024_b6_solution )
```

### `putnam_2025_b1` · `PutnamBench.putnam_2025_b1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( color : ( ( EuclideanSpace ℝ ( Fin 2 ) ) → Bool ) ) , ∀ ( _ : ( ∀ s : ( Affine.Simplex ℝ ( _root_.EuclideanSpace ℝ ( Fin 2 ) ) 2 ) , ( ∀ ( _ : ( ∀ ( i j : ( Fin 3 ) ) , ( ( color ( Affine.Simplex.points s i ) ) = ( color ( Affine.Simplex.points s j ) ) ) ) ) , ( ( color ( Affine.Simplex.circumcenter s ) ) = ( color ( Affine.Simplex.points s 0 ) ) ) ) ) ) , depends_only% [ color ] ( ∃ c : Bool , ∀ ( P : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ( ( color P ) = c ) )
```

### `putnam_2025_b2` · `PutnamBench.putnam_2025_b2`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( f : ( ℝ → ℝ ) ) , ∀ ( _ : ( _root_.ContinuousOn f ( Set.Icc ( 0 : ℝ ) 1 ) ) ) , ∀ ( _ : ( _root_.StrictMonoOn f ( Set.Icc ( 0 : ℝ ) 1 ) ) ) , ∀ ( _ : ( ∀ x ∈ ( Set.Icc ( 0 : ℝ ) 1 ) , ( 0 ≤ ( f x ) ) ) ) , ( ( ( intervalIntegral ( fun ( x : ℝ ) => ( x * ( f x ) ) ) 0 1 MeasureTheory.volume ) / ( intervalIntegral ( fun ( x : ℝ ) => ( f x ) ) 0 1 MeasureTheory.volume ) ) < ( ( intervalIntegral ( fun ( x : ℝ ) => ( x * ( ( f x ) ^ 2 ) ) ) 0 1 MeasureTheory.volume ) / ( intervalIntegral ( fun ( x : ℝ ) => ( ( f x ) ^ 2 ) ) 0 1 MeasureTheory.volume ) ) )
```

### `putnam_2025_b3` · `PutnamBench.putnam_2025_b3`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
PutnamBench.putnam_2025_b3_solution ↔ ( ∀ ( S : ( Set ℕ ) ) , ∀ ( _ : ( Set.Nonempty S ) ) , ∀ ( _ : ( ∀ n ∈ S , ( 0 < n ) ) ) , ∀ ( _ : ( ∀ n ∈ S , ( ∀ d : ℕ , ∀ ( _ : ( 0 < d ) ) , ( ∀ ( _ : ( d ∣ ( IRStatement.natSub ( 2025 ^ n ) ( 15 ^ n ) ) ) ) , ( d ∈ S ) ) ) ) ) , ( S = { n : ℕ | ( 0 < n ) } ) )
```

### `putnam_2025_b4` · `PutnamBench.putnam_2025_b4`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( m : ℕ ) , ∀ ( A : ( Matrix ( Fin ( m + 2 ) ) ( Fin ( m + 2 ) ) ℕ ) ) , ∀ ( _ : ( ∀ ( i j : ( Fin ( ( m + 1 ) + 1 ) ) ) , ( ∀ ( _ : ( ( i + j ) ≤ m ) ) , ( ( A i j ) = 0 ) ) ) ) , ∀ ( _ : ( ∀ i : ( Fin ( m + 1 ) ) , ( ∀ j : ( Fin ( ( m + 1 ) + 1 ) ) , ( ( ( A ( Fin.succ i ) j ) = ( A ( Fin.castSucc i ) j ) ) ∨ ( ( A ( Fin.succ i ) j ) = ( ( A ( Fin.castSucc i ) j ) + 1 ) ) ) ) ) ) , ∀ ( _ : ( ∀ i : ( Fin ( ( m + 1 ) + 1 ) ) , ( ∀ j : ( Fin ( m + 1 ) ) , ( ( ( A i ( Fin.succ j ) ) = ( A i ( Fin.castSucc j ) ) ) ∨ ( ( A i ( Fin.succ j ) ) = ( ( A i ( Fin.castSucc j ) ) + 1 ) ) ) ) ) ) , ∀ ( S : ℕ ) , ∀ ( _ : @Eq ℕ S ( ( ∑ ( i : Fin ( m + 2 ) ) , ( ∑ ( j : Fin ( m + 2 ) ) , ( A i j ) ) ) ) ) , ∀ ( N : ℕ ) , ∀ ( _ : @Eq ℕ N ( ( Finset.card ( Finset.filter ( fun ( p : ( ( Fin ( ( m + 1 ) + 1 ) ) × ( Fin ( ( m + 1 ) + 1 ) ) ) ) => ( ( A ( Prod.fst p ) ( Prod.snd p ) ) ≠ 0 ) ) Finset.univ ) ) ) ) , ( ( 3 * S ) ≤ ( ( m + 4 ) * N ) )
```

### `putnam_2025_b5` · `PutnamBench.putnam_2025_b5`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ℕ ) , ∀ ( _ : ( Nat.Prime p ) ) , ∀ ( _ : ( 3 < p ) ) , ( ( ( ( p / 4 ) - 1 ) : ℚ ) < ( ( Finset.card ( Finset.filter ( fun k => ( ( PutnamBench.modInv p ( k + 1 ) ) < ( PutnamBench.modInv p k ) ) ) ( Finset.Icc 1 ( IRStatement.natSub p 2 ) ) ) ) : ℚ ) )
```

### `putnam_2025_b6` · `PutnamBench.putnam_2025_b6`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( IsGreatest { r : ℝ | ( ∃ g : ( ℕ → ℕ ) , ( ( ∀ n : ℕ , ∀ ( _ : ( 0 < n ) ) , ( 0 < ( g n ) ) ) ∧ ( ∀ n : ℕ , ∀ ( _ : ( 0 < n ) ) , ( ( ( ( g ( g n ) ) ^ r ) : ℝ ) ≤ ( ( ( g ( n + 1 ) ) - ( g n ) ) : ℝ ) ) ) ) ) } PutnamBench.putnam_2025_b6_solution )
```

Grammar regression for Decade2020B: 2897/2897 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.
