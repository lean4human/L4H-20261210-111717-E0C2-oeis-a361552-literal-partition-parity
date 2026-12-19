-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Bilateral.HannaPentagonalPartitionParity

open D5.S1.Recurrence.Bilateral.HannaPentagonalPartitionParity
open scoped PowerSeries.WithPiTopology

theorem wishpool_solution : wishpool_target_prop := by
  have resolution := D5.S1.Recurrence.Bilateral.HannaPentagonalPartitionParity.result
  unfold LiteralResolution at resolution
  rcases resolution with ⟨_, _, hsum, hA, hall, _, _⟩
  have hcoeffs := hall _ hA
  unfold wishpool_target_prop
  refine ⟨generatingUnit (R := ℤ), ?_, hcoeffs.1, ?_, hcoeffs.2.2⟩
  · have hSeries := hsum (generatingUnit (R := ℤ))
    unfold Original at hA
    rw [hA] at hSeries
    exact hSeries
  · intro B hB
    unfold HannaA361552.IsGeneratingSeries at hB
    have hOriginal : Original B := (hsum B).unique hB
    exact (hall B hOriginal).2.1
