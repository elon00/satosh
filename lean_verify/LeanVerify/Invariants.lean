import LeanVerify.Transitions
namespace LeanVerify
def satoshSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= satoshMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
