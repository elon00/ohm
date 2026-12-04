import LeanVerify.Transitions
namespace LeanVerify
def ohmSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ohmMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
