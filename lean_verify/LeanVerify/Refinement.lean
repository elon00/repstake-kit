import LeanVerify.Correctness
namespace LeanVerify
def repstake_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (repstake_kitMint repstake_kitInit 2 (2 * repstake_kitUnitCostWei)).isSome = true := by decide
example : repstake_kitMint { repstake_kitInit with locked := 2 } 1 repstake_kitUnitCostWei = none := by decide
example : repstake_kitAcceptOwner repstake_kitInit 0 = none := by decide
end LeanVerify
