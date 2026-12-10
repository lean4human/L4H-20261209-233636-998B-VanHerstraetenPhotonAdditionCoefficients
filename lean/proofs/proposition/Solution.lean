-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Quantum.Entanglement.PhotonAddedMajorizationCoefficients

open D5.S3.Quantum.Entanglement

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, photonAddedCoefficientExpansion,
    PhotonAddedMajorizationCoefficients.claim, PhotonAddedMajorizationCoefficients.Expansion]
    using PhotonAddedMajorizationCoefficients.result
