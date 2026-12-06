import LeanVerify.Transitions
namespace LeanVerify
def multinet_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= multinet_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
