import Lake
open Lake DSL

package «lean-indian-constitution» where
  leanOptions := #[
    ⟨`autoImplicit, false⟩
  ]

@[default_target]
lean_lib IndConst where
  roots := #[`IndConst]
