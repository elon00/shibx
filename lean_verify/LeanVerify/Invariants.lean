import LeanVerify.Transitions
namespace LeanVerify
def shibxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= shibxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
