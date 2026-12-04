import LeanVerify.Transitions
namespace LeanVerify
def idgateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= idgateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
