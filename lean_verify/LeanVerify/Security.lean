import LeanVerify.Invariants
namespace LeanVerify
theorem gene_spafford_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gene_spafford_aiMint st amt val = none := by
  simp [gene_spafford_aiMint, hLock]

theorem gene_spafford_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gene_spafford_aiUnitCostWei) : gene_spafford_aiMint st amt val = none := by
  unfold gene_spafford_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem gene_spafford_ai_zero_owner_rejected (st : ContractState) :
    gene_spafford_aiAcceptOwner st 0 = none := by
  simp [gene_spafford_aiAcceptOwner]
end LeanVerify
