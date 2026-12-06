import LeanVerify.Transitions
namespace LeanVerify
def repstake_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= repstake_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
