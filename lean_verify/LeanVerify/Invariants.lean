import LeanVerify.Transitions
namespace LeanVerify
def tideSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tideMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
