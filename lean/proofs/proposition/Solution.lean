-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.SubspaceCodes.MRDDensityColumnLimit

open D5.S3.Combinatorics.SubspaceCodes.MRDDensityColumnReduction (density mrdDimension P gaussian)

theorem wishpool_solution : wishpool_target_prop := by
  intro K instField instFintype n d hn hd hdn
  have hd1 : 1 ≤ d := by omega
  have hne : d ≠ 1 := by omega
  have h := D5.S3.Combinatorics.SubspaceCodes.MRDDensityColumnLimit.result K n d hn hd1 hdn
  have hdensity :
      (fun m : ℕ => density K n m (mrdDimension n m d) d) =
        (fun m : ℕ => GRSZMRD.density K n m (GRSZMRD.mrdDimension n m d) d) := rfl
  have heuler : P (Fintype.card K) = GRSZMRD.eulerProduct (Fintype.card K) := rfl
  have hgaussian :
      gaussian (Fintype.card K) n (d - 1) = GRSZMRD.gaussian (Fintype.card K) n (d - 1) := rfl
  rw [if_neg hne, hdensity, heuler, hgaussian] at h
  exact h
