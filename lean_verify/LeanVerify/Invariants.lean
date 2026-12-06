import LeanVerify.Transitions
namespace LeanVerify
def tum_private_amm_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tum_private_amm_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
