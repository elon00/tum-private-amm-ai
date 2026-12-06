import LeanVerify.Correctness
namespace LeanVerify
def tum_private_amm_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tum_private_amm_aiMint tum_private_amm_aiInit 2 (2 * tum_private_amm_aiUnitCostWei)).isSome = true := by decide
example : tum_private_amm_aiMint { tum_private_amm_aiInit with locked := 2 } 1 tum_private_amm_aiUnitCostWei = none := by decide
example : tum_private_amm_aiAcceptOwner tum_private_amm_aiInit 0 = none := by decide
end LeanVerify
