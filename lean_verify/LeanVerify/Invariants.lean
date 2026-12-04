import LeanVerify.Transitions
namespace LeanVerify
def blendSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= blendMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
