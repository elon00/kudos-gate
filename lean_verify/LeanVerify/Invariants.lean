import LeanVerify.Transitions
namespace LeanVerify
def kudos_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kudos_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
