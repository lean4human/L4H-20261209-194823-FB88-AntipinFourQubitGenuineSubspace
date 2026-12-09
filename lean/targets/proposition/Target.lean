import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.LinearAlgebra.StdBasis
import Mathlib.Data.Complex.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.LinearAlgebra.Matrix.Defs

open scoped BigOperators

abbrev AntipinGES.Bit := Fin 2
abbrev AntipinGES.Party := Fin 4

abbrev AntipinGES.Qubit := AntipinGES.Bit → ℂ
abbrev AntipinGES.Ququart := Fin 4 → ℂ
abbrev AntipinGES.TwoQubit := TensorProduct ℂ AntipinGES.Qubit AntipinGES.Qubit

abbrev AntipinGES.Config := AntipinGES.Bit × AntipinGES.Bit × AntipinGES.Bit × AntipinGES.Bit
abbrev AntipinGES.State := AntipinGES.Config → ℂ
abbrev AntipinGES.Original := (Fin 4 × Fin 4) → ℂ

-- AntipinGES.Party 0 = A₁; 1 = A₂; 2 = B₁; 3 = B₂.
noncomputable def AntipinGES.coordinate (q : AntipinGES.Config) : AntipinGES.Party → AntipinGES.Bit :=
  ![q.1, q.2.1, q.2.2.1, q.2.2.2]

noncomputable def AntipinGES.IsProductAcross (s : Finset AntipinGES.Party) (z : AntipinGES.State) : Prop :=
  ∃
    (f : ({p : AntipinGES.Party // p ∈ s} → AntipinGES.Bit) → ℂ)
    (g : ({p : AntipinGES.Party // p ∉ s} → AntipinGES.Bit) → ℂ),
    ∀ q : AntipinGES.Config,
      z q =
        f (fun p => AntipinGES.coordinate q p.val) *
        g (fun p => AntipinGES.coordinate q p.val)

noncomputable def AntipinGES.IsGES (W : Submodule ℂ AntipinGES.State) : Prop :=
  ∀ z : AntipinGES.State,
    z ∈ W →
    z ≠ 0 →
    ∀ s : Finset AntipinGES.Party,
      s.Nonempty →
      s ≠ Finset.univ →
      ¬ AntipinGES.IsProductAcross s z

noncomputable def AntipinGES.ket44 (a b : Fin 4) : AntipinGES.Original :=
  Pi.single (a, b) 1

noncomputable def AntipinGES.ket22 (a b : AntipinGES.Bit) : AntipinGES.TwoQubit :=
  TensorProduct.tmul ℂ
    (Pi.single a 1 : AntipinGES.Qubit)
    (Pi.single b 1 : AntipinGES.Qubit)

noncomputable def AntipinGES.v35 (parameterValues : Fin 7 → ℝ) : Fin 7 → AntipinGES.Original :=
  ![
    (Real.sqrt (parameterValues 0) : ℂ) • AntipinGES.ket44 0 0 +
      (Real.sqrt (1 - parameterValues 0) : ℂ) • AntipinGES.ket44 2 1,

    (Real.sqrt (parameterValues 1) : ℂ) • AntipinGES.ket44 1 2 +
      (Real.sqrt (1 - parameterValues 1) : ℂ) • AntipinGES.ket44 3 3,

    (Real.sqrt (parameterValues 2) : ℂ) • AntipinGES.ket44 0 1 +
      (Real.sqrt (1 - parameterValues 2) : ℂ) • AntipinGES.ket44 3 2,

    (Real.sqrt (parameterValues 3) : ℂ) • AntipinGES.ket44 3 0 +
      (Real.sqrt (1 - parameterValues 3) : ℂ) • AntipinGES.ket44 2 2,

    (Real.sqrt (parameterValues 4) : ℂ) • AntipinGES.ket44 1 1 +
      (Real.sqrt (1 - parameterValues 4) : ℂ) • AntipinGES.ket44 0 3,

    (Real.sqrt (parameterValues 5) : ℂ) • AntipinGES.ket44 1 0 +
      (Real.sqrt (1 - parameterValues 5) : ℂ) • AntipinGES.ket44 2 3,

    (Real.sqrt (parameterValues 6) : ℂ) • AntipinGES.ket44 2 0 +
      (Real.sqrt (1 - parameterValues 6) : ℂ) • AntipinGES.ket44 3 1
  ]

noncomputable def AntipinGES.columns39 : Fin 4 → AntipinGES.TwoQubit :=
  ![
    (1 / 6 : ℂ) •
      ((5 : ℂ) • AntipinGES.ket22 0 0 - AntipinGES.ket22 0 1 +
        (3 : ℂ) • AntipinGES.ket22 1 0 - AntipinGES.ket22 1 1),

    (1 / 6 : ℂ) •
      (-AntipinGES.ket22 0 0 + (5 : ℂ) • AntipinGES.ket22 0 1 +
        (3 : ℂ) • AntipinGES.ket22 1 0 - AntipinGES.ket22 1 1),

    (1 / 2 : ℂ) •
      (AntipinGES.ket22 0 0 + AntipinGES.ket22 0 1 -
        AntipinGES.ket22 1 0 + AntipinGES.ket22 1 1),

    (1 / 6 : ℂ) •
      (-AntipinGES.ket22 0 0 - AntipinGES.ket22 0 1 +
        (3 : ℂ) • AntipinGES.ket22 1 0 + (5 : ℂ) • AntipinGES.ket22 1 1)
  ]

noncomputable def AntipinGES.columns40 : Fin 4 → AntipinGES.TwoQubit :=
  ![
    (1 / 3 : ℂ) •
      (-AntipinGES.ket22 0 0 + (2 : ℂ) • AntipinGES.ket22 0 1 +
        (2 : ℂ) • AntipinGES.ket22 1 1),

    (1 / 3 : ℂ) •
      ((2 : ℂ) • AntipinGES.ket22 0 0 - AntipinGES.ket22 0 1 +
        (2 : ℂ) • AntipinGES.ket22 1 1),

    AntipinGES.ket22 1 0,

    (1 / 3 : ℂ) •
      ((2 : ℂ) • AntipinGES.ket22 0 0 + (2 : ℂ) • AntipinGES.ket22 0 1 -
        AntipinGES.ket22 1 1)
  ]

noncomputable def AntipinGES.substitution39 : AntipinGES.Ququart →ₗ[ℂ] AntipinGES.TwoQubit :=
  (Pi.basisFun ℂ (Fin 4)).constr ℂ AntipinGES.columns39

noncomputable def AntipinGES.substitution40 : AntipinGES.Ququart →ₗ[ℂ] AntipinGES.TwoQubit :=
  (Pi.basisFun ℂ (Fin 4)).constr ℂ AntipinGES.columns40

noncomputable def AntipinGES.twoBasis :
    Module.Basis (AntipinGES.Bit × AntipinGES.Bit) ℂ AntipinGES.TwoQubit :=
  (Pi.basisFun ℂ AntipinGES.Bit).tensorProduct
    (Pi.basisFun ℂ AntipinGES.Bit)

noncomputable def AntipinGES.inputCoordinates :
    TensorProduct ℂ AntipinGES.Ququart AntipinGES.Ququart ≃ₗ[ℂ] AntipinGES.Original :=
  ((Pi.basisFun ℂ (Fin 4)).tensorProduct
    (Pi.basisFun ℂ (Fin 4))).equivFun

noncomputable def AntipinGES.outputCoordinates :
    TensorProduct ℂ AntipinGES.TwoQubit AntipinGES.TwoQubit ≃ₗ[ℂ] AntipinGES.State :=
  ((AntipinGES.twoBasis.tensorProduct AntipinGES.twoBasis).reindex
    (Equiv.prodAssoc AntipinGES.Bit AntipinGES.Bit (AntipinGES.Bit × AntipinGES.Bit))).equivFun

noncomputable def AntipinGES.factorwise : AntipinGES.Original →ₗ[ℂ] AntipinGES.State :=
  AntipinGES.outputCoordinates.toLinearMap.comp
    ((TensorProduct.map AntipinGES.substitution39 AntipinGES.substitution40).comp
      AntipinGES.inputCoordinates.symm.toLinearMap)

noncomputable def AntipinGES.transformed (parameterValues : Fin 7 → ℝ) (i : Fin 7) : AntipinGES.State :=
  AntipinGES.factorwise (AntipinGES.v35 parameterValues i)

noncomputable def AntipinGES.S (parameterValues : Fin 7 → ℝ) : Submodule ℂ AntipinGES.State :=
  Submodule.span ℂ (Set.range (AntipinGES.transformed parameterValues))

noncomputable def wishpool_target_prop : Prop :=
  ∀ parameterValues : Fin 7 → ℝ,
    (∀ i, 0 < parameterValues i ∧ parameterValues i < 1) →
    AntipinGES.IsGES (AntipinGES.S parameterValues)
