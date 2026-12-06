import LeanVerify.Transitions
namespace LeanVerify
def unification_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= unification_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
