import LeanVerify.Transitions
namespace LeanVerify
def runexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= runexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
