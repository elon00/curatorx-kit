import LeanVerify.Transitions
namespace LeanVerify
def curatorx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= curatorx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
