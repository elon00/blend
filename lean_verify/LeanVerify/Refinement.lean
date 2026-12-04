import LeanVerify.Correctness
namespace LeanVerify
def blendInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (blendMint blendInit 2 (2 * blendUnitCostWei)).isSome = true := by decide
example : blendMint { blendInit with locked := 2 } 1 blendUnitCostWei = none := by decide
example : blendAcceptOwner blendInit 0 = none := by decide
end LeanVerify
