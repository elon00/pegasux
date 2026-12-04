import LeanVerify.Transitions
namespace LeanVerify
def pegasuxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pegasuxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
