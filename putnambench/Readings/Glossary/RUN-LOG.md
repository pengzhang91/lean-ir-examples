# Glossary check log

Written by `glossary.py` from the saved glossary pages; do not edit.

- Decade1960A: 0/11 labels of PutnamBench have a checked definition; 11 without; 0/0 random trees recovered
- Decade1960B: 0/9 labels of PutnamBench have a checked definition; 9 without; 0/0 random trees recovered
- Decade1970A: 0/26 labels of PutnamBench have a checked definition; 26 without; 0/0 random trees recovered
- Decade1970B: 0/17 labels of PutnamBench have a checked definition; 17 without; 0/0 random trees recovered
- Decade1980A: 0/36 labels of PutnamBench have a checked definition; 36 without; 0/0 random trees recovered
- Decade1980B: 0/32 labels of PutnamBench have a checked definition; 32 without; 0/0 random trees recovered
- Decade1990A: 0/24 labels of PutnamBench have a checked definition; 24 without; 0/0 random trees recovered
- Decade1990B: 2/31 labels of PutnamBench have a checked definition; 29 without; 100/100 random trees recovered
- Decade2000A: 0/23 labels of PutnamBench have a checked definition; 23 without; 0/0 random trees recovered
- Decade2000B: 4/28 labels of PutnamBench have a checked definition; 24 without; 200/200 random trees recovered
- Decade2010A: 0/28 labels of PutnamBench have a checked definition; 28 without; 0/0 random trees recovered
- Decade2010B: 0/34 labels of PutnamBench have a checked definition; 34 without; 0/0 random trees recovered
- Decade2020A: 3/31 labels of PutnamBench have a checked definition; 28 without; 150/150 random trees recovered
- Decade2020B: 0/20 labels of PutnamBench have a checked definition; 20 without; 0/0 random trees recovered

## Decade1960A

SHA-256 of the checked page: `e67df3b2f7bba8895d5cee18e398794a434b74474a6159488a48bbd34e765729`

## Decade1960B

SHA-256 of the checked page: `2723db14f40b0f6feb621f97792ac533cb0e725b948e5daa8e13112573f9afa9`

## Decade1970A

SHA-256 of the checked page: `bac4ad2825f3e3586275a37df3cfb193f0ed483624a18cf24e511f6218c156b6`

## Decade1970B

SHA-256 of the checked page: `ca6d61912bcf513636c266cf1955bdcac4a909f89e7ce35be385c52a2241656d`

## Decade1980A

SHA-256 of the checked page: `aba56a1a3130f89f9847a41fc0793da27fc8d5dbdbc5fb4bb3bf28ed62580677`

## Decade1980B

SHA-256 of the checked page: `4ab1f241b0eb1e0d8614d7339bb355d629141ae32463be5832f7c39eba005e79`

## Decade1990A

SHA-256 of the checked page: `051fde8d4f90fa1107c68374aa711f742ebc62a3402941974f1ccae8e4281336`

## Decade1990B

SHA-256 of the checked page: `ccc502d028b52d7bb66a7d09a1ecb0e3eb282fc95597466241ba4937ba3411b2`

### *distance to the nearest integer* · `PutnamBench.dist_to_int`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the definition statement: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( r : ℝ ) , ( ( PutnamBench.dist_to_int r ) = ( abs ( r - ( _root_.round r ) ) ) )
```

### *tetration* · `PutnamBench.tetration`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the definition statement: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( x : ℕ ) , ( ( ( PutnamBench.tetration x 0 ) = 1 ) ) ∧ ( ( ∀ m : ℕ , ( ( PutnamBench.tetration x ( m + 1 ) ) = ( x ^ ( PutnamBench.tetration x m ) ) ) ) )
```

## Decade2000A

SHA-256 of the checked page: `76f695a93018c32c4b2694e965962d03b349730b91bc134c0f5003caff597605`

## Decade2000B

SHA-256 of the checked page: `65442fe4101ffa1b2881c110e02cca69efdd81a3d026053ddcc661c89c52eaea`

### *a rational point* · `PutnamBench.is_rational_point`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the definition statement: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( p : ( ( Fin 2 ) → ℝ ) ) , ( ( PutnamBench.is_rational_point p ) ) ↔ ( ( ∃ a b : ℚ , ( ( a = ( p 0 ) ) ∧ ( b = ( p 1 ) ) ) ) )
```

### *circle* · `PutnamBench.real_circle`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the definition statement: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( c : ( EuclideanSpace ℝ ( Fin 2 ) ) ) , ∀ ( r : ℝ ) , ( ( PutnamBench.real_circle c r ) = { p : ( EuclideanSpace ℝ ( Fin 2 ) ) | ( ( Dist.dist p c ) = r ) } )
```

### *limited* · `PutnamBench.klimited`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the definition statement: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( k n : ℕ ) , ∀ ( s : ( Equiv.Perm ( Fin n ) ) ) , ( ( PutnamBench.klimited k n s ) ) ↔ ( ∀ ( i : ( Fin n ) ) , ( ( ( abs ( ( ( ( s i ) : ℕ ) : ℤ ) - ( ( i : ℕ ) : ℤ ) ) ) : ℤ ) ≤ ( k : ℤ ) ) )
```

### *proof 1* · `PutnamBenchInput.putnam_2000_b3._proof_1`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the definition statement: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( N : ℕ ) , ∀ ( _ : ( N > 0 ) ) , ∀ ( _ : ( ¬ ( ( 1 ≤ N ) ) ) ) , _root_.False
```

## Decade2010A

SHA-256 of the checked page: `35935fdc1d3802ebf4d5fe21f9039240646aaf91baffd8ad7f7282fc7e804adb`

## Decade2010B

SHA-256 of the checked page: `23cb749cad2e6e4d3ed2aacf5eba45a4bf12a54e31314c27b89499abc78c4a97`

## Decade2020A

SHA-256 of the checked page: `c32322d9633ac361f13ae0be10259eb6b22a0307a90a28d939c5dcdab38f6567`

### *b* · `PutnamBench.b`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the definition statement: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( PutnamBench.b 0 ) = 0 ) ) ∧ ( ( ∀ n : ℕ , ( ( PutnamBench.b ( n + 1 ) ) = ( ( ( 2 * ( ( PutnamBench.b n ) ^ 2 ) ) + ( PutnamBench.b n ) ) + 1 ) ) ) )
```

### *f* · `PutnamBench.f`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the definition statement: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( s : ( ( Fin n ) → ( Units ℤ ) ) ) , ( ( PutnamBench.f n s ) = ( Finset.card ( Finset.filter ( fun ( «σ» : ( Equiv.Perm ( Fin ( n + 1 ) ) ) ) => ( ∀ i : ( Fin n ) , ( 0 < ( ( Units.val ( s i ) ) * ( ( «σ» ( Fin.succ i ) ) - ( «σ» ( Fin.castSucc i ) ) ) ) ) ) ) Finset.univ ) ) )
```

### *number of ones* · `PutnamBench.num_ones`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the definition statement: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( ( PutnamBench.num_ones [] ) = 0 ) ) ∧ ( ∀ ( h : ℕ ) , ∀ ( t : ( List ℕ ) ) , ( ( PutnamBench.num_ones ( List.cons h t ) ) = ( if ir_h : ( h = 1 ) then ( ( PutnamBench.num_ones t ) + 1 ) else ( PutnamBench.num_ones t ) ) ) )
```

## Decade2020B

SHA-256 of the checked page: `e69e0b1c6e867863d93d4799532a959379fe3fc2316226459b292f6cabfc7f86`
