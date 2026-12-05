import LeanVerify.Transitions
namespace LeanVerify
def stackxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= stackxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
