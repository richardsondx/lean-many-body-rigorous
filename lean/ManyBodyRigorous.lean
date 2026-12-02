import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# lean-many-body-rigorous, Tier 1 pilot

This library builds the recorded finite class of rigorous
many-body physics in Lean, and states the ground state area
law class, the Hubbard ground state class, the PEPS
representation class, and the dilute gas bound class as
recorded schema forms in the same file.

The proved layer is the recorded finite class. A finite
spectrum is a nonempty Finset of reals. The ground energy
is its minimum. For this class this file proves that the
ground energy is a member of the spectrum, that the ground
energy sits at or below every recorded level, and that the
ground energy of a two level spectrum {E0, E1} with
E0 at or below E1 is E0. The area law side is recorded
bound algebra: the recorded area law bound is a constant
times a boundary size, and this file proves that the bound
doubles when the boundary doubles, that the bound of a sum
of two boundary sizes is the sum of the bounds, that the
bound grows with the boundary size when the constant is
nonnegative, and that subadditivity plus the area bound on
each part gives the area bound on the union.

The stated layer is the problem level. The ground state
area law class of Hastings (2007), the Hubbard ground
state class of the Commons problems PC-000442 and
PC-000601, the PEPS representation class for area law
states, and the dilute Bose and Fermi gas bound class are
stated as recorded schema forms with named parameters.
Each one is labelled a recorded schema form in its
docstring. No area law for any Hamiltonian and no Hubbard
ground state is proved here. That layer is the GAP step.

Physlib holds a home for this field and no problem level
result. Physlib/CondensedMatter/LatticeModels holds exactly
one file, Basic.lean, 18 lines. Its module doc says the
module provides a home for hopping Hamiltonians,
tight-binding and Hubbard-type models, and spin lattice
models, and names a future design issue on real-space and
momentum-space Hamiltonians. The file holds no definition,
no theorem, and no Hamiltonian, and it holds no ground
state result and no area law. This library does not rebuild
that home. It builds the missing problem-level layer only.
Mathlib holds no area law, no PEPS class, and no Hubbard
model: its one Hubbard hit cites the textbook of Hubbard
and West on differential equations. The audit is in the
expansion run workspace, file evidence/audit-x5.txt.

The OpenRSI problem classes this library records: the
Hubbard ground state problems PC-000442, zero-temperature
order in the doped square-lattice repulsive Hubbard model,
and PC-000601, ground-state antiferromagnetism in the
half-filled square-lattice Hubbard model. The bench task
hubbard-encoding-cost is not stated here: it is an encoding
cost problem, a different shape. GAP.md names each gap.

This file proves the first theorems of the recorded finite
class. It states recorded schema forms of the problem
classes. It does not prove them. GAP.md names each gap.
-/

namespace ManyBodyRigorous

/-- The ground energy of a recorded finite spectrum: a
finite spectrum is a nonempty Finset of reals, and the
ground energy is its minimum. -/
noncomputable def groundEnergy (s : Finset ℝ) (hs : s.Nonempty) : ℝ :=
  s.min' hs

/-- The recorded area law bound with constant c and
boundary size L: the bound is c times L. -/
def areaBound (c L : ℝ) : ℝ := c * L

/-- A recorded schema form of the ground state area law
class, Hastings 2007. `GroundEntropy` is a parameter:
`GroundEntropy L` marks the ground state entropy of a
region with boundary size L. The schema says the ground
state entropy sits at or below the recorded area law bound
with constant c, for each boundary size L. The area law
itself, for a gapped Hamiltonian, is not built here. That
layer is the GAP step. This file does not prove this
statement. -/
def AreaLawStatement (GroundEntropy : ℝ → ℝ) (c : ℝ) : Prop :=
  ∀ L : ℝ, GroundEntropy L ≤ areaBound c L

/-- A recorded schema form of the Hubbard ground state
class, Commons PC-000442 and PC-000601.
`IsHubbardGroundEnergy` is a parameter:
`IsHubbardGroundEnergy t U E` marks E as a ground state
energy of the Hubbard model with hopping t and repulsion
U. The schema says a ground energy exists for each
positive hopping and each positive repulsion. PC-000442
asks which orders form in the doped square-lattice
repulsive Hubbard model at zero temperature. PC-000601
asks whether the half-filled square-lattice Hubbard model
has antiferromagnetic ground states for each positive U
over t. Neither problem is proved here. That layer is the
GAP step. This file does not prove this statement. -/
def HubbardGroundStateStatement
    (IsHubbardGroundEnergy : ℝ → ℝ → ℝ → Prop) : Prop :=
  ∀ t U : ℝ, 0 < t → 0 < U → ∃ E : ℝ, IsHubbardGroundEnergy t U E

/-- A recorded schema form of the PEPS representation class
for area law states. `RepresentableWithBond` is a
parameter: `RepresentableWithBond D` marks that the state
class has a projected entangled pair state representation
with bond dimension D. The schema says such a bond
dimension exists. The tensor network layer itself is not
built here. That layer is the GAP step. This file does not
prove this statement. -/
def PEPSStatement (RepresentableWithBond : ℕ → Prop) : Prop :=
  ∃ D : ℕ, RepresentableWithBond D

/-- A recorded schema form of the dilute Bose and Fermi gas
bound class, the D32 discovery area; Huang and Yang 1957
for the Bose gas. `IsGasEnergy` is a parameter:
`IsGasEnergy ρ E` marks E as an energy of the dilute gas
at density ρ. `GasBound` is a parameter that marks the
bound at each density. The schema says each such energy
sits at or below its bound. The gas Hamiltonian layer
itself is not built here. That layer is the GAP step.
This file does not prove this statement. -/
def DiluteGasBoundStatement
    (IsGasEnergy : ℝ → ℝ → Prop) (GasBound : ℝ → ℝ) : Prop :=
  ∀ ρ E : ℝ, IsGasEnergy ρ E → E ≤ GasBound ρ

/-- The ground energy of a recorded finite spectrum is a
member of the spectrum. -/
theorem groundEnergy_mem {s : Finset ℝ} {hs : s.Nonempty} :
    groundEnergy s hs ∈ s :=
  Finset.min'_mem s hs

/-- The variational principle of the recorded class: the
ground energy sits at or below every recorded level. -/
theorem groundEnergy_le {s : Finset ℝ} {hs : s.Nonempty} {e : ℝ}
    (he : e ∈ s) : groundEnergy s hs ≤ e :=
  Finset.min'_le s e he

/-- The ground energy of a two level spectrum {E0, E1}
with E0 at or below E1 is E0. -/
theorem groundEnergy_pair {E0 E1 : ℝ} (h : E0 ≤ E1) :
    groundEnergy {E0, E1}
      ⟨E0, Finset.mem_insert_self E0 {E1}⟩ = E0 := by
  apply le_antisymm
  · exact groundEnergy_le (Finset.mem_insert_self E0 {E1})
  · have hm := groundEnergy_mem (s := {E0, E1})
      (hs := ⟨E0, Finset.mem_insert_self E0 {E1}⟩)
    simp only [Finset.mem_insert, Finset.mem_singleton] at hm
    rcases hm with h1 | h1
    · rw [h1]
    · rw [h1]; exact h

/-- The recorded area law bound doubles when the boundary
size doubles. -/
theorem areaBound_double {c L : ℝ} :
    areaBound c (2 * L) = 2 * areaBound c L := by
  show c * (2 * L) = 2 * (c * L)
  ring

/-- The recorded area law bound of a sum of two boundary
sizes is the sum of the bounds. -/
theorem areaBound_add {c L1 L2 : ℝ} :
    areaBound c (L1 + L2) = areaBound c L1 + areaBound c L2 := by
  show c * (L1 + L2) = c * L1 + c * L2
  ring

/-- The recorded area law bound grows with the boundary
size when the constant is nonnegative. -/
theorem areaBound_mono {c L1 L2 : ℝ} (hc : 0 ≤ c) (h : L1 ≤ L2) :
    areaBound c L1 ≤ areaBound c L2 := by
  show c * L1 ≤ c * L2
  exact mul_le_mul_of_nonneg_left h hc

/-- Subadditivity plus the area bound on each part gives
the area bound on the union, in the recorded class. Each
hypothesis is named and is a hypothesis of the theorem:
hsub is subadditivity of the recorded entropy, hA is the
area bound on the first part, and hB is the area bound on
the second part. -/
theorem union_entropy_bound {S_AB S_A S_B c L_A L_B : ℝ}
    (hsub : S_AB ≤ S_A + S_B) (hA : S_A ≤ areaBound c L_A)
    (hB : S_B ≤ areaBound c L_B) :
    S_AB ≤ areaBound c (L_A + L_B) := by
  rw [areaBound_add]
  linarith

end ManyBodyRigorous

#print axioms ManyBodyRigorous.groundEnergy_mem
#print axioms ManyBodyRigorous.groundEnergy_le
#print axioms ManyBodyRigorous.groundEnergy_pair
#print axioms ManyBodyRigorous.areaBound_double
#print axioms ManyBodyRigorous.areaBound_add
#print axioms ManyBodyRigorous.areaBound_mono
#print axioms ManyBodyRigorous.union_entropy_bound
