import LeanVerify.Transitions
namespace LeanVerify
def magnetoreception_northSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= magnetoreception_northMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
