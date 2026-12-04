import LeanVerify.Transitions
namespace LeanVerify
def compoundrSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= compoundrMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
