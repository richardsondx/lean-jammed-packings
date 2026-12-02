import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-jammed-packings, Tier 1 pilot

This library builds the recorded problem-level layer of
lowest-density strictly jammed packings of equal spheres
and disks. It records a packing fraction value, a disk
packing fraction value in two dimensions, a jamming
margin value, and two recorded density values of the
class. It states the lowest-density strictly jammed
packing class as a recorded schema form in the same
file.

The proved layer is elementary real algebra. The
packing fraction is recorded as n * v / V, the count
times the single sphere volume over the container
volume, and this file proves its positivity, its
doubling in the count, and its additivity in the
count. The disk packing fraction is recorded as
n * a / A in two dimensions, and this file proves its
positivity, its doubling in the count, and its
additivity in the count. The jamming margin is
recorded as a difference of two recorded values, and
this file proves its positivity at ordered data and
its vanishing at equal data. The recorded candidate
value 4937 / 10000 and the recorded loose value
5500 / 10000 are recorded constants of the class, and
this file proves the candidate value positive and
below the loose value. That comparison is arithmetic
on the recorded values. It is a comparison inside the
recorded class only.

The stated layer is the packing layer. The
lowest-density strictly jammed packing class (bench
task jammed-packing-lowdensity) is stated as a
recorded schema form with named parameters. The
schema form is labelled a recorded schema form in
its docstring. No packing, no sphere configuration,
and no jamming verification of that layer is proved
here. That layer is the GAP step.

Physlib holds zero files on strictly jammed packings
at the lowest density. The expansion recount records
packing and jamming greps at 0 files on both sides.
The recount is in the expansion run workspace, file
evidence/mapping-bench-recount-v01.md.

The problem class this library records: lowest-density
strictly jammed packings of equal spheres (and disks),
bench task jammed-packing-lowdensity. The strictly
jammed categories in the recorded class follow
Torquato, Truskett, and Debenedetti, Physical Review
Letters 84 (2000). The lowest-density strictly jammed
value itself is open.

This file proves the first theorems of the recorded
problem-level class. It states recorded schema forms
of the jammed packing classes. It does not prove
them. GAP.md names each gap.
-/

namespace JammedPackings

/-- The recorded packing fraction value: n * v / V,
with count n, single sphere volume v, and container
volume V. -/
noncomputable def packingFraction (n v V : ℝ) : ℝ :=
  n * v / V

/-- The recorded disk packing fraction value in two
dimensions: n * a / A, with count n, single disk
area a, and container area A. -/
noncomputable def diskPackingFraction (n a A : ℝ) : ℝ :=
  n * a / A

/-- The recorded jamming margin value: a - b, with a
and b two recorded density or rigidity values of the
class. A positive margin records separation of the
two values. The jamming verification itself is not
built here. -/
noncomputable def jammingMargin (a b : ℝ) : ℝ := a - b

/-- The recorded low density candidate value of the
class: 4937 / 10000. A recorded constant of the
class. -/
noncomputable def lowDensityCandidate : ℝ := 4937 / 10000

/-- The recorded loose packing value of the class:
5500 / 10000. A recorded constant of the class. -/
noncomputable def loosePackingValue : ℝ := 5500 / 10000

/-- A recorded schema form of the lowest-density
strictly jammed packing class, bench task
jammed-packing-lowdensity. `PackingClass` is a
parameter: `PackingClass phi` marks the density
value phi as the density of a strictly jammed
packing of equal spheres (and disks) in the recorded
class. The schema says a strictly jammed packing
density value exists in the recorded class below a
recorded threshold parameter. The packing itself,
the strict jamming verification, and the lowest
density question are not built here. That layer is
the GAP step. This file does not prove this
statement. -/
def JammedPackingStatement (PackingClass : ℝ → Prop)
    (threshold : ℝ) : Prop :=
  ∃ phi : ℝ, PackingClass phi ∧ 0 < phi ∧ phi < threshold

/-- The packing fraction value is positive at
positive data. The positivity of n, of v, and of V
are hypotheses of the theorem. -/
theorem packingFraction_pos {n v V : ℝ} (hn : 0 < n)
    (hv : 0 < v) (hV : 0 < V) :
    0 < packingFraction n v V :=
  div_pos (mul_pos hn hv) hV

/-- Doubling the count doubles the packing fraction
value. -/
theorem packingFraction_double_n (n v V : ℝ) :
    packingFraction (2 * n) v V
      = 2 * packingFraction n v V := by
  unfold packingFraction
  ring

/-- The packing fraction value is additive in the
count: the value at a sum of two counts is the sum
of the two values. -/
theorem packingFraction_add_n (n1 n2 v V : ℝ) :
    packingFraction (n1 + n2) v V
      = packingFraction n1 v V
        + packingFraction n2 v V := by
  unfold packingFraction
  ring

/-- The packing fraction value vanishes at zero
count. -/
theorem packingFraction_zero_n (v V : ℝ) :
    packingFraction 0 v V = 0 := by
  unfold packingFraction
  ring

/-- The disk packing fraction value is positive at
positive data. The positivity of n, of a, and of A
are hypotheses of the theorem. -/
theorem diskPackingFraction_pos {n a A : ℝ}
    (hn : 0 < n) (ha : 0 < a) (hA : 0 < A) :
    0 < diskPackingFraction n a A :=
  div_pos (mul_pos hn ha) hA

/-- Doubling the count doubles the disk packing
fraction value. -/
theorem diskPackingFraction_double_n (n a A : ℝ) :
    diskPackingFraction (2 * n) a A
      = 2 * diskPackingFraction n a A := by
  unfold diskPackingFraction
  ring

/-- The disk packing fraction value is additive in
the count. -/
theorem diskPackingFraction_add_n (n1 n2 a A : ℝ) :
    diskPackingFraction (n1 + n2) a A
      = diskPackingFraction n1 a A
        + diskPackingFraction n2 a A := by
  unfold diskPackingFraction
  ring

/-- The jamming margin value is positive at ordered
data. The ordering of a and b is a hypothesis of
the theorem. -/
theorem jammingMargin_pos {a b : ℝ} (h : b < a) :
    0 < jammingMargin a b := by
  unfold jammingMargin
  linarith

/-- The jamming margin value vanishes at equal
data. -/
theorem jammingMargin_self (a : ℝ) :
    jammingMargin a a = 0 := by
  unfold jammingMargin
  ring

/-- The recorded low density candidate value is
positive. -/
theorem lowDensityCandidate_pos :
    0 < lowDensityCandidate := by
  unfold lowDensityCandidate
  norm_num

/-- The recorded low density candidate value is
below the recorded loose packing value. This is
arithmetic on the recorded constants. -/
theorem lowDensityCandidate_lt_loosePackingValue :
    lowDensityCandidate < loosePackingValue := by
  unfold lowDensityCandidate loosePackingValue
  norm_num

end JammedPackings

#print axioms JammedPackings.packingFraction_pos
#print axioms JammedPackings.packingFraction_double_n
#print axioms JammedPackings.packingFraction_add_n
#print axioms JammedPackings.packingFraction_zero_n
#print axioms JammedPackings.diskPackingFraction_pos
#print axioms JammedPackings.diskPackingFraction_double_n
#print axioms JammedPackings.diskPackingFraction_add_n
#print axioms JammedPackings.jammingMargin_pos
#print axioms JammedPackings.jammingMargin_self
#print axioms JammedPackings.lowDensityCandidate_pos
#print axioms JammedPackings.lowDensityCandidate_lt_loosePackingValue
