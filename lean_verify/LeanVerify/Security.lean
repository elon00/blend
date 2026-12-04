import LeanVerify.Invariants
namespace LeanVerify
theorem blend_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : blendMint st amt val = none := by
  simp [blendMint, hLock]

theorem blend_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * blendUnitCostWei) : blendMint st amt val = none := by
  unfold blendMint
  simp [Nat.not_le_of_lt hUnder]

theorem blend_zero_owner_rejected (st : ContractState) :
    blendAcceptOwner st 0 = none := by
  simp [blendAcceptOwner]
end LeanVerify
