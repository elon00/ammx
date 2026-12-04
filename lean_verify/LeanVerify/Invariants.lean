import LeanVerify.Transitions
namespace LeanVerify
def ammxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ammxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
