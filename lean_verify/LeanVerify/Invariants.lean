import LeanVerify.Transitions
namespace LeanVerify
def darkpool_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= darkpool_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
