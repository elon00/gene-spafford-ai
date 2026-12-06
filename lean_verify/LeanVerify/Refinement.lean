import LeanVerify.Correctness
namespace LeanVerify
def gene_spafford_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gene_spafford_aiMint gene_spafford_aiInit 2 (2 * gene_spafford_aiUnitCostWei)).isSome = true := by decide
example : gene_spafford_aiMint { gene_spafford_aiInit with locked := 2 } 1 gene_spafford_aiUnitCostWei = none := by decide
example : gene_spafford_aiAcceptOwner gene_spafford_aiInit 0 = none := by decide
end LeanVerify
