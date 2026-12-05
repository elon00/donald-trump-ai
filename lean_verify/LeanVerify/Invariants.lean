import LeanVerify.Transitions
namespace LeanVerify
def donald_trump_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= donald_trump_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
