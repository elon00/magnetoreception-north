import LeanVerify.Correctness
namespace LeanVerify
def magnetoreception_northInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (magnetoreception_northMint magnetoreception_northInit 2 (2 * magnetoreception_northUnitCostWei)).isSome = true := by decide
example : magnetoreception_northMint { magnetoreception_northInit with locked := 2 } 1 magnetoreception_northUnitCostWei = none := by decide
example : magnetoreception_northAcceptOwner magnetoreception_northInit 0 = none := by decide
end LeanVerify
