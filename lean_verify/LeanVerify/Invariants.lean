import LeanVerify.Transitions
namespace LeanVerify
def aureolSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aureolMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
