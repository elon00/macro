import LeanVerify.Correctness
namespace LeanVerify
def macroInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (macroMint macroInit 2 (2 * macroUnitCostWei)).isSome = true := by decide
example : macroMint { macroInit with locked := 2 } 1 macroUnitCostWei = none := by decide
example : macroAcceptOwner macroInit 0 = none := by decide
end LeanVerify
