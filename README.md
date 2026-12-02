# lean-many-body-rigorous

[![Lean](https://github.com/richardsondx/lean-many-body-rigorous/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-many-body-rigorous/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Rigorous many-body physics in Lean. The library builds the recorded finite class: a finite spectrum is a nonempty Finset of reals, and the ground energy is its minimum. It proves that the ground energy is a member of the spectrum, that the ground energy sits at or below every recorded level, and that the ground energy of a two level spectrum is its lower level. On the area law side it proves recorded bound algebra: the bound doubles when the boundary doubles, the bound of a sum is the sum of the bounds, the bound grows with the boundary size, and subadditivity plus the area bound on each part gives the area bound on the union. It states the ground state area law class, the Hubbard ground state class, the PEPS representation class, and the dilute gas bound class as recorded schema forms with named parameters. No area law for any Hamiltonian and no Hubbard ground state is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded finite class: a recorded finite spectrum, its ground energy, and area law bound algebra, with the problem side as recorded schema forms. This scope is narrowed on purpose. Physlib holds a home for lattice models, named below. This pilot builds the missing problem-level layer only, which neither Mathlib nor Physlib holds. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds CondensedMatter/LatticeModels: exactly one file, Basic.lean, 18 lines, whose module doc says the module provides a home for hopping Hamiltonians, tight-binding and Hubbard-type models, and spin lattice models. The file holds no definition, no theorem, and no Hamiltonian, and it holds no ground state result and no area law. This project does not rebuild that home. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: ground state 3 files in Physlib, 0 in Mathlib. Area law 0 and 0. Hubbard 1 and 1. PEPS 0 and 0. Eigenstate thermalization 0 and 0. Many-body localization 0 and 0. Tight-binding 1 and 0. The Physlib ground state hits are single particle quantum mechanics: the harmonic oscillator ground state in two files and the hydrogen ground state in one file. No hit is a many-body ground state. The Physlib Hubbard hit and the Physlib tight-binding hit are the same file, CondensedMatter/LatticeModels/Basic.lean, the home file named above. The Mathlib Hubbard hit is Analysis/ODE/Gronwall.lean, which cites the textbook of Hubbard and West on differential equations. No Mathlib or Physlib file holds an area law, a PEPS class, or a Hubbard ground state result. The audit is in the expansion run workspace, file evidence/audit-x5.txt.

## What Lean has checked

Seven named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `groundEnergy_mem` in [lean/ManyBodyRigorous.lean](lean/ManyBodyRigorous.lean): the ground energy of a recorded finite spectrum is a member of the spectrum.
- `groundEnergy_le` in [lean/ManyBodyRigorous.lean](lean/ManyBodyRigorous.lean): the ground energy sits at or below every recorded level. The level is in the spectrum, a hypothesis of the theorem. This is the variational principle of the recorded class.
- `groundEnergy_pair` in [lean/ManyBodyRigorous.lean](lean/ManyBodyRigorous.lean): the ground energy of the two level spectrum {E0, E1} is E0. The order, E0 at or below E1, is a hypothesis of the theorem.
- `areaBound_double` in [lean/ManyBodyRigorous.lean](lean/ManyBodyRigorous.lean): the recorded area law bound doubles when the boundary size doubles, areaBound c (2 * L) = 2 * areaBound c L.
- `areaBound_add` in [lean/ManyBodyRigorous.lean](lean/ManyBodyRigorous.lean): the recorded area law bound of a sum of two boundary sizes is the sum of the bounds.
- `areaBound_mono` in [lean/ManyBodyRigorous.lean](lean/ManyBodyRigorous.lean): the recorded area law bound grows with the boundary size. The constant is nonnegative and the first boundary size is at or below the second, hypotheses of the theorem.
- `union_entropy_bound` in [lean/ManyBodyRigorous.lean](lean/ManyBodyRigorous.lean): the entropy of a union sits at or below the recorded area law bound of the summed boundary sizes. The theorem has three recorded hypotheses: subadditivity, S_AB at most S_A + S_B; the area bound on the first part, S_A at most areaBound c L_A; and the area bound on the second part, S_B at most areaBound c L_B.

Four statements sit in the same file, stated and not proved:

- `AreaLawStatement`: a recorded schema form of the ground state area law class, Hastings 2007. `GroundEntropy` is a parameter that marks the ground state entropy at each boundary size. The schema says the entropy sits at or below the recorded area law bound at each boundary size.
- `HubbardGroundStateStatement`: a recorded schema form of the Hubbard ground state class, Commons PC-000442 and PC-000601. `IsHubbardGroundEnergy` is a parameter that marks a ground state energy at each hopping and repulsion. The schema says a ground energy exists for each positive hopping and each positive repulsion.
- `PEPSStatement`: a recorded schema form of the PEPS representation class for area law states. `RepresentableWithBond` is a parameter that marks representation at each bond dimension. The schema says a bond dimension exists.
- `DiluteGasBoundStatement`: a recorded schema form of the dilute Bose and Fermi gas bound class, the D32 discovery area, Huang and Yang 1957 for the Bose gas. `IsGasEnergy` and `GasBound` are parameters that mark the gas energies and the bound at each density. The schema says each such energy sits at or below its bound.

Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded finite spectrum class: the ground energy as the minimum of a nonempty Finset of reals, its membership in the spectrum, and its bound on every recorded level.
- The ground energy of a two level spectrum, computed from the order of its two levels.
- Recorded area law bound algebra: doubling, addition over boundary parts, and growth in the boundary size.
- The union bound: subadditivity plus the area bound on each part gives the area bound on the union, in the recorded class.
- Recorded schema forms, in Lean, of the ground state area law class, the Hubbard ground state class, the PEPS representation class, and the dilute gas bound class.

## What this project does not claim

- It does not prove an area law for any Hamiltonian. The area law class is stated as a recorded schema form only.
- It does not build a lattice Hamiltonian. No Hamiltonian, no lattice, and no tensor network is defined in this file.
- It does not rebuild the LatticeModels home in Physlib. That home stays in Physlib. This library builds the problem-level layer only.
- It does not state the bench task hubbard-encoding-cost. That task is an encoding cost problem, a different shape: it asks for a fermion to qubit encoding of the Fermi-Hubbard model with the least total Pauli weight and no ancillas.
- It does not prove the Hubbard ground state problems PC-000442 or PC-000601. Both are stated as a recorded schema form only.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build ManyBodyRigorous
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/ManyBodyRigorous.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds CondensedMatter/LatticeModels, one home file for hopping Hamiltonians, tight-binding and Hubbard-type models, and spin lattice models, with no definition, no theorem, no ground state result, and no area law. Its ground state hits are single particle: the harmonic oscillator and hydrogen ground states. Mathlib holds no area law, no PEPS class, and no Hubbard model. Its one Hubbard hit cites the textbook of Hubbard and West on differential equations. This project builds the recorded finite class and proves its first theorems. The audit is in the expansion run workspace, file evidence/audit-x5.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-many-body-rigorous,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-many-body-rigorous: Rigorous many-body physics in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-many-body-rigorous}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
