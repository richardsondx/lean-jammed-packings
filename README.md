# lean-jammed-packings

[![Lean](https://github.com/richardsondx/lean-jammed-packings/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-jammed-packings/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


Lowest-density strictly jammed packings in Lean. The library builds the recorded problem-level layer of lowest-density strictly jammed packings of equal spheres and disks: the packing fraction value is recorded as n * v / V, the disk packing fraction value as n * a / A, the jamming margin value as a difference of two recorded values, and two recorded density values of the class, 4937 / 10000 and 5500 / 10000. It proves packing fraction positivity, doubling, and additivity in the count, disk fraction positivity, doubling, and additivity in the count, jamming margin positivity and vanishing at equal data, and the comparison of the two recorded density values. It states the lowest-density strictly jammed packing class as a recorded schema form with named parameters. No packing, no sphere configuration, and no jamming verification of that layer is proved. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of the recorded problem-level class: packing fraction algebra, disk fraction algebra, and margin algebra, with the packing and jamming layer as a recorded schema form. Physlib holds zero files on strictly jammed packings at the lowest density. This pilot builds the missing problem-level layer only, which Physlib does not hold. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. Physlib holds zero files on strictly jammed packings at the lowest density. The expansion recount records packing and jamming greps at 0 files on both sides. This library records the problem-level layer of that area only. |

## Status

Pilot done. Tier 1, 2 Dec 2026, Wave 3 of the bench expansion.

Audit, 2 Dec 2026: the expansion recount records packing and jamming greps at 0 files on both sides. The recount is in the expansion run workspace, file evidence/mapping-bench-recount-v01.md. No Physlib or Physics in Lean file holds a strictly jammed packing density, a packing fraction for this class, or a jamming margin.

## What Lean has checked

Eleven named theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `packingFraction_pos` in [lean/JammedPackings.lean](lean/JammedPackings.lean): the packing fraction value is positive at positive data. The positivity of n, of v, and of V are hypotheses of the theorem.
- `packingFraction_double_n` in [lean/JammedPackings.lean](lean/JammedPackings.lean): doubling the count doubles the packing fraction value.
- `packingFraction_add_n` in [lean/JammedPackings.lean](lean/JammedPackings.lean): the packing fraction value is additive in the count.
- `packingFraction_zero_n` in [lean/JammedPackings.lean](lean/JammedPackings.lean): the packing fraction value vanishes at zero count.
- `diskPackingFraction_pos` in [lean/JammedPackings.lean](lean/JammedPackings.lean): the disk packing fraction value is positive at positive data. The positivity of n, of a, and of A are hypotheses of the theorem.
- `diskPackingFraction_double_n` in [lean/JammedPackings.lean](lean/JammedPackings.lean): doubling the count doubles the disk packing fraction value.
- `diskPackingFraction_add_n` in [lean/JammedPackings.lean](lean/JammedPackings.lean): the disk packing fraction value is additive in the count.
- `jammingMargin_pos` in [lean/JammedPackings.lean](lean/JammedPackings.lean): the jamming margin value is positive at ordered data. The ordering is a hypothesis of the theorem.
- `jammingMargin_self` in [lean/JammedPackings.lean](lean/JammedPackings.lean): the jamming margin value vanishes at equal data.
- `lowDensityCandidate_pos` in [lean/JammedPackings.lean](lean/JammedPackings.lean): the recorded low density candidate value 4937 / 10000 is positive.
- `lowDensityCandidate_lt_loosePackingValue` in [lean/JammedPackings.lean](lean/JammedPackings.lean): the recorded low density candidate value is below the recorded loose packing value 5500 / 10000. Arithmetic on recorded constants.

One statement sits in the same file, stated and not proved:

- `JammedPackingStatement`: a recorded schema form of the lowest-density strictly jammed packing class, bench task jammed-packing-lowdensity. `PackingClass` is a parameter that marks a density value as the density of a strictly jammed packing of equal spheres (and disks) in the recorded class. The schema says a strictly jammed packing density value exists in the recorded class below a recorded threshold parameter.



Lean exits 0, no sorry, no admit.

## What this project covers

- The recorded packing fraction class: positivity, doubling, additivity, and vanishing in the count.
- The recorded disk fraction class: positivity, doubling, and additivity in the count.
- The recorded margin class: positivity at ordered data and vanishing at equal data.
- The recorded density values: positivity of the candidate value and its comparison with the loose value.
- A recorded schema form, in Lean, of the lowest-density strictly jammed packing class.

## What this project does not claim

- It does not build a packing of spheres or disks and it does not verify strict jamming for any configuration.
- It does not find the lowest-density strictly jammed packing and it does not prove any density value optimal.
- The comparison of the two recorded density values is arithmetic on recorded constants. It proves nothing about built packings.

Those items are open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build JammedPackings
```

Exit 0, no sorry. The check compiles lean/JammedPackings.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds zero files on strictly jammed packings at the lowest density. The expansion recount records packing and jamming greps at 0 files on both sides. This project builds the recorded problem-level class and proves its first theorems. The recount is in the expansion run workspace, file evidence/mapping-bench-recount-v01.md.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-jammed-packings,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-jammed-packings: Lowest-density strictly jammed packings in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-jammed-packings}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
