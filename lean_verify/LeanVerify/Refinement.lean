import LeanVerify.Correctness
namespace LeanVerify
def donald_trump_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (donald_trump_aiMint donald_trump_aiInit 2 (2 * donald_trump_aiUnitCostWei)).isSome = true := by decide
example : donald_trump_aiMint { donald_trump_aiInit with locked := 2 } 1 donald_trump_aiUnitCostWei = none := by decide
example : donald_trump_aiAcceptOwner donald_trump_aiInit 0 = none := by decide
end LeanVerify
