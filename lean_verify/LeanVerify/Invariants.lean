import LeanVerify.Transitions
namespace LeanVerify
def whispr_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= whispr_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
