# Glossary check log

Written by `glossary.py` from the saved glossary pages; do not edit.

- TestAIMEIMO: 0/0 labels of miniF2F have a checked definition; 0 without; 0/0 random trees recovered
- TestAMC: 0/0 labels of miniF2F have a checked definition; 0 without; 0/0 random trees recovered
- TestAlgebra1: 0/0 labels of miniF2F have a checked definition; 0 without; 0/0 random trees recovered
- TestAlgebra2: 0/0 labels of miniF2F have a checked definition; 0 without; 0/0 random trees recovered
- TestNumberTheory1: 0/0 labels of miniF2F have a checked definition; 0 without; 0/0 random trees recovered
- TestNumberTheory2: 0/0 labels of miniF2F have a checked definition; 0 without; 0/0 random trees recovered
- TestCustom: 0/0 labels of miniF2F have a checked definition; 0 without; 0/0 random trees recovered
- ValidAIMEIMO: 0/0 labels of miniF2F have a checked definition; 0 without; 0/0 random trees recovered
- ValidAMC: 0/0 labels of miniF2F have a checked definition; 0 without; 0/0 random trees recovered
- ValidAlgebra1: 0/0 labels of miniF2F have a checked definition; 0 without; 0/0 random trees recovered
- ValidAlgebra2: 1/1 labels of miniF2F have a checked definition; 0 without; 50/50 random trees recovered
- ValidNumberTheory1: 0/0 labels of miniF2F have a checked definition; 0 without; 0/0 random trees recovered
- ValidNumberTheory2: 0/0 labels of miniF2F have a checked definition; 0 without; 0/0 random trees recovered
- ValidCustom: 0/0 labels of miniF2F have a checked definition; 0 without; 0/0 random trees recovered

## TestAIMEIMO

SHA-256 of the checked page: `56d2a5c0f8654d14881e5c4d2913a4e990df44cd89027a06a91c4eaea977ba8c`

## TestAMC

SHA-256 of the checked page: `9c03f8bbaae3bcec601cad66efcc01a20d590c9b8b3c42452a458ab013a9c819`

## TestAlgebra1

SHA-256 of the checked page: `cf0ec932011a39676b9d9673f3b2b001da6d61d7df69a7503a814a5d8c81c01f`

## TestAlgebra2

SHA-256 of the checked page: `c474930ac640a05647aab11e84cef317ca75ac4bb2e7b823d05d2aae82f4cd9a`

## TestNumberTheory1

SHA-256 of the checked page: `8eb7986cad368e586e68425db0541ff189c787820af581e751e31d3752bff420`

## TestNumberTheory2

SHA-256 of the checked page: `7363435b997ba2a7919a2b0a50d2e3f438a98e2cd9c5b50d8992e99e1e7cb971`

## TestCustom

SHA-256 of the checked page: `3b0e68613b2cb3012c3f814d80ff7eb4072600481a86dfb633515d90a49e1565`

## ValidAIMEIMO

SHA-256 of the checked page: `74a2339dc4ddd6f10fb93b9aec17051de22a2c96e807cd2c9a0fb278cfa2f908`

## ValidAMC

SHA-256 of the checked page: `c0c3247797e62b5a641ba89b6af54fc14f4ccacb0c9318f5bc52ed1ff2311fb9`

## ValidAlgebra1

SHA-256 of the checked page: `a08442396c19c12d970f7a24f6a2eace97b64950254f03aa9c1e595a78252221`

## ValidAlgebra2

SHA-256 of the checked page: `3e3c9160e1d8bb42168dfab4301bf040703806570f7084bb2e74687718e65372`

### *real nth root* · `Real.nthRoot`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the definition statement: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
∀ ( n : ℕ ) , ∀ ( r : ℝ ) , ( ( Real.nthRoot n r ) = ( if ir_h : ( Even n ) then ( r ^ ( Inv.inv ( n : ℝ ) ) ) else ( ( ( SignType.cast ( SignType.sign r ) ) ^ n ) * ( ( abs r ) ^ ( Inv.inv ( n : ℝ ) ) ) ) ) )
```

## ValidNumberTheory1

SHA-256 of the checked page: `8494905e0c257766cd92c40db8f89292c84b4c167b1ec4411da283e83d61a7cb`

## ValidNumberTheory2

SHA-256 of the checked page: `5ba65eaf9f5c029a4bd5e512d691336cb7842e93bd8e3fc368f8bfdb8b1434a9`

## ValidCustom

SHA-256 of the checked page: `6bdb5b5c823cc503fc9f61a4e7a918e060934da8dba5191645f3f095c7dd3a1b`
