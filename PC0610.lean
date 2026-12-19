import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Algebra.Polynomial.BigOperators
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
Three parts of the fixed energy argument. The variables indexing affine roots
may include repetitions. The exclusion lemma takes the local displacement as
input. Its conclusion excludes a whole closed subset of a cylinder.
-/

namespace FermiVariety
open Polynomial

section Separation

variable {K ι : Type*} [Field K]

/-- Each index represents a pair of roots from distinct packets.
The two affine motions can share an initial value. -/
noncomputable def cross (a b u v : ι → K) (i : ι) : K[X] :=
  C (a i - b i) + C (u i - v i) * X

theorem cross_degree {a b u v : ι → K} {i : ι} (h : u i ≠ v i) :
    (cross a b u v i).natDegree = 1 := by
  unfold cross
  rw [natDegree_add_eq_right_of_natDegree_lt, natDegree_C_mul_X _ (sub_ne_zero.mpr h)]
  rw [natDegree_C, natDegree_C_mul_X _ (sub_ne_zero.mpr h)]
  exact Nat.zero_lt_one

/-- The leading coefficient stays nonzero regardless of internal
multiplicities in either packet. -/
theorem cross_top (s : Finset ι) (a b u v : ι → K)
    (h : ∀ i ∈ s, u i ≠ v i) :
    (∏ i ∈ s, cross a b u v i).coeff s.card = ∏ i ∈ s, (u i - v i) ∧
    (∏ i ∈ s, cross a b u v i).coeff s.card ≠ 0 := by
  have he := coeff_prod_of_natDegree_le s (cross a b u v) 1
    (fun i hi => (cross_degree (h i hi)).le)
  have h1 : ∀ i, (cross a b u v i).coeff 1 = u i - v i := by
    intro i
    simp [cross]
  simp only [mul_one, h1] at he
  refine ⟨he, ?_⟩
  rw [he]
  exact Finset.prod_ne_zero_iff.mpr fun i hi => sub_ne_zero.mpr (h i hi)

/-- In any finite sample with more points than cross pairs there
is a parameter with no coincidence between the two packets. -/
theorem separate (s : Finset ι) (a b u v : ι → K)
    (h : ∀ i ∈ s, u i ≠ v i) (sample : Finset K) (hs : s.card < sample.card) :
    ∃ t ∈ sample, ∀ i ∈ s, a i + u i * t ≠ b i + v i * t := by
  classical
  let p := ∏ i ∈ s, cross a b u v i
  have hp : p ≠ 0 := by
    intro hz
    have htop : p.coeff s.card ≠ 0 := (cross_top s a b u v h).2
    exact htop (by rw [hz, coeff_zero])
  have hd : p.natDegree = s.card := by
    have hf : ∀ i ∈ s, cross a b u v i ≠ 0 := Finset.prod_ne_zero_iff.mp hp
    unfold p
    rw [natDegree_prod _ _ hf]
    calc
      _ = ∑ _i ∈ s, 1 := Finset.sum_congr rfl fun i hi => cross_degree (h i hi)
      _ = _ := by simp
  have hn : ¬sample ⊆ p.roots.toFinset := by
    intro hc
    have hbound := (Finset.card_le_card hc).trans
      (p.roots.toFinset_card_le.trans (Polynomial.card_roots' p))
    rw [hd] at hbound
    exact (not_le.mpr hs) hbound
  obtain ⟨t, ht, hnt⟩ := Finset.not_subset.mp hn
  refine ⟨t, ht, ?_⟩
  intro i hi heq
  apply hnt
  rw [Multiset.mem_toFinset, mem_roots hp, IsRoot.def]
  unfold p
  rw [eval_prod]
  apply Finset.prod_eq_zero hi
  simp only [cross, eval_add, eval_C, eval_mul, eval_X]
  linear_combination heq

end Separation

section Cylinder

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- The increase of a linear height beats the cost of moving the
perpendicular coordinate in a quadratic penalty. -/
theorem penalty_step (u du : V) {t dt c r h : ℝ}
    (hc : 0 ≤ c) (hu : ‖u‖ ≤ r) (hd : ‖du‖ ≤ h)
    (hgain : c * (2 * r * h + h ^ 2) < dt) :
    t - c * ‖u‖ ^ 2 < t + dt - c * ‖u + du‖ ^ 2 := by
  have hp := mul_le_mul hu hd (norm_nonneg du) ((norm_nonneg u).trans hu)
  have hi := (le_abs_self _).trans (abs_real_inner_le_norm u du)
  have hsq : ‖du‖ ^ 2 ≤ h ^ 2 := by
    nlinarith [norm_nonneg du]
  have hupp : ‖u + du‖ ^ 2 - ‖u‖ ^ 2 ≤ 2 * r * h + h ^ 2 := by
    rw [norm_add_sq_real]
    linarith
  linarith [mul_le_mul_of_nonneg_left hupp hc]

/-- A compact set cannot meet the central part of a wall if the local
displacement holds away from the side and the end regions are empty.
The perpendicular coordinate is measured from the cylinder axis. -/
theorem exclude_wall (S : Set (V × ℝ)) (hcompact : IsCompact S)
    {c r h T : ℝ} (hc : 0 < c) (hr : 0 ≤ r) (hside : 2 * T < c * r ^ 2)
    (height : ∀ p ∈ S, p.2 ≤ T)
    (step : ∀ p ∈ S, ‖p.1‖ < r →
      ∃ du : V, ∃ dt : ℝ, (p.1 + du, p.2 + dt) ∈ S ∧ ‖du‖ ≤ h ∧
        c * (2 * r * h + h ^ 2) < dt) :
    ∀ t : ℝ, -T ≤ t → (0, t) ∉ S := by
  intro t ht hmem
  let f : V × ℝ → ℝ := fun p => p.2 - c * ‖p.1‖ ^ 2
  have hcont : Continuous f :=
    continuous_snd.sub (continuous_const.mul (continuous_fst.norm.pow 2))
  obtain ⟨p, hp, hmax⟩ := hcompact.exists_isMaxOn ⟨_, hmem⟩ hcont.continuousOn
  have hge : t ≤ f p := by simpa [f] using hmax hmem
  have hsmall : ‖p.1‖ < r := by
    by_contra! hbad
    have hsq : r ^ 2 ≤ ‖p.1‖ ^ 2 := by nlinarith
    unfold f at hge
    linarith [height p hp, mul_le_mul_of_nonneg_left hsq hc.le]
  obtain ⟨du, dt, hnext, hd, hg⟩ := step p hp hsmall
  exact (not_lt.mpr (hmax hnext)) (penalty_step p.1 du hc.le hsmall.le hd hg)

end Cylinder

/-- Exact pullback of twice the signed area primitive along the
rotated, radially rescaled planar free branch. The radial derivative
cancels for any value of ds. -/
theorem area_difference (x y dx dy s ds energy : ℝ)
    (h : (s ^ 2 - 1) * (x ^ 2 + y ^ 2) = energy) :
    ((-s*y) * (ds*x+s*dx) - (s*x) * (-ds*y-s*dy) - (x*dy-y*dx)) *
        (x ^ 2 + y ^ 2) = energy * (x*dy-y*dx) := by
  rw [← h]
  ring

#print axioms cross_top
#print axioms separate
#print axioms exclude_wall
#print axioms area_difference

end FermiVariety
