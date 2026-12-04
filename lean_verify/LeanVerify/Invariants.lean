import LeanVerify.Transitions
namespace LeanVerify
def kudosSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kudosMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
