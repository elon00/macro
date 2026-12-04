import LeanVerify.Transitions
namespace LeanVerify
def macroSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= macroMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
