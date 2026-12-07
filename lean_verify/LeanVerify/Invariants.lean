import LeanVerify.Transitions
namespace LeanVerify
def golem_clay_assemblerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= golem_clay_assemblerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
