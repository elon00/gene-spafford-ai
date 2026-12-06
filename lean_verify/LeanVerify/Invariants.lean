import LeanVerify.Transitions
namespace LeanVerify
def gene_spafford_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gene_spafford_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
