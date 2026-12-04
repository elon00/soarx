import LeanVerify.Transitions
namespace LeanVerify
def soarxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= soarxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
