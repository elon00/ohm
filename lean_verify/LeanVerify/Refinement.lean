import LeanVerify.Correctness
namespace LeanVerify
def ohmInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ohmMint ohmInit 2 (2 * ohmUnitCostWei)).isSome = true := by decide
example : ohmMint { ohmInit with locked := 2 } 1 ohmUnitCostWei = none := by decide
example : ohmAcceptOwner ohmInit 0 = none := by decide
end LeanVerify
