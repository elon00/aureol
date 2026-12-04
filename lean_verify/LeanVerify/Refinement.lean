import LeanVerify.Correctness
namespace LeanVerify
def aureolInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (aureolMint aureolInit 2 (2 * aureolUnitCostWei)).isSome = true := by decide
example : aureolMint { aureolInit with locked := 2 } 1 aureolUnitCostWei = none := by decide
example : aureolAcceptOwner aureolInit 0 = none := by decide
end LeanVerify
