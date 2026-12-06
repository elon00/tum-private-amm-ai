import LeanVerify.Invariants
namespace LeanVerify
theorem tum_private_amm_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tum_private_amm_aiMint st amt val = none := by
  simp [tum_private_amm_aiMint, hLock]

theorem tum_private_amm_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tum_private_amm_aiUnitCostWei) : tum_private_amm_aiMint st amt val = none := by
  unfold tum_private_amm_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem tum_private_amm_ai_zero_owner_rejected (st : ContractState) :
    tum_private_amm_aiAcceptOwner st 0 = none := by
  simp [tum_private_amm_aiAcceptOwner]
end LeanVerify
