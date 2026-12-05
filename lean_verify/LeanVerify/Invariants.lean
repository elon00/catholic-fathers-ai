import LeanVerify.Transitions
namespace LeanVerify
def catholic_fathers_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= catholic_fathers_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
