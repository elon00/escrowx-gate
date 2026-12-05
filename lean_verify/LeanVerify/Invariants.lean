import LeanVerify.Transitions
namespace LeanVerify
def escrowx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= escrowx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
