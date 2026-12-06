import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_secret_private_computeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_secret_private_computeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
