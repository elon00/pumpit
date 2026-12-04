import LeanVerify.Transitions
namespace LeanVerify
def pumpitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pumpitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
