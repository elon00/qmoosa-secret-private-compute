import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_secret_private_compute_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_secret_private_computeMint st amt val = none := by
  simp [qmoosa_secret_private_computeMint, hLock]

theorem qmoosa_secret_private_compute_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_secret_private_computeUnitCostWei) : qmoosa_secret_private_computeMint st amt val = none := by
  unfold qmoosa_secret_private_computeMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_secret_private_compute_zero_owner_rejected (st : ContractState) :
    qmoosa_secret_private_computeAcceptOwner st 0 = none := by
  simp [qmoosa_secret_private_computeAcceptOwner]
end LeanVerify
