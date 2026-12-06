import LeanVerify.Correctness
namespace LeanVerify
def golem_clay_assemblerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (golem_clay_assemblerMint golem_clay_assemblerInit 2 (2 * golem_clay_assemblerUnitCostWei)).isSome = true := by decide
example : golem_clay_assemblerMint { golem_clay_assemblerInit with locked := 2 } 1 golem_clay_assemblerUnitCostWei = none := by decide
example : golem_clay_assemblerAcceptOwner golem_clay_assemblerInit 0 = none := by decide
end LeanVerify
