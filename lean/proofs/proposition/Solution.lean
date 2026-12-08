-- trureturing-ref: 2c59c13aa5f9f7bccf16b802de9a1d3fc22cc71f
import Target
import D5.S1.Recurrence.Periodic.BalaA281440TotientSquarePeriod

open D5.S1.Recurrence.Periodic.BalaA281440TotientSquarePeriod (claim result)
open D5.S1.Recurrence.Residue.IntegralEGFComposition (eCoeff)

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, claim, eCoeff, pow_one] using result
