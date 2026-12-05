import LeanVerify.Correctness
namespace LeanVerify
def catholic_fathers_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (catholic_fathers_aiMint catholic_fathers_aiInit 2 (2 * catholic_fathers_aiUnitCostWei)).isSome = true := by decide
example : catholic_fathers_aiMint { catholic_fathers_aiInit with locked := 2 } 1 catholic_fathers_aiUnitCostWei = none := by decide
example : catholic_fathers_aiAcceptOwner catholic_fathers_aiInit 0 = none := by decide
end LeanVerify
