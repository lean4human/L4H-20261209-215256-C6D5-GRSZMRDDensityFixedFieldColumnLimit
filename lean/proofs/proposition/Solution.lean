-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.SubspaceCodes.MRDDensityColumnLimit

theorem wishpool_solution : wishpool_target_prop := by
  intro K instField instFintype n d hn hd hdn
  have hd1 : 1 ≤ d := by omega
  have hne : d ≠ 1 := by omega
  have h := D5.S3.Combinatorics.SubspaceCodes.MRDDensityColumnLimit.result K n d hn hd1 hdn
  simpa only [if_neg hne] using h
