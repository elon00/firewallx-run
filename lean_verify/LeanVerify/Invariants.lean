import LeanVerify.Transitions
namespace LeanVerify
def firewallx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= firewallx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
