import LeanVerify.Transitions
namespace LeanVerify
def physicxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= physicxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
