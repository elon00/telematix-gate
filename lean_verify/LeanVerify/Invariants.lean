import LeanVerify.Transitions
namespace LeanVerify
def telematix_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= telematix_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
