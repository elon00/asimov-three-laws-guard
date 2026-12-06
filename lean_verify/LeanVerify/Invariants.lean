import LeanVerify.Transitions
namespace LeanVerify
def asimov_three_laws_guardSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= asimov_three_laws_guardMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
