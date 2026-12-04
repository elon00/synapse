import LeanVerify.Transitions
namespace LeanVerify
def synapseSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= synapseMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
