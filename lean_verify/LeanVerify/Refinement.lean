import LeanVerify.Correctness
namespace LeanVerify
def kudosInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kudosMint kudosInit 2 (2 * kudosUnitCostWei)).isSome = true := by decide
example : kudosMint { kudosInit with locked := 2 } 1 kudosUnitCostWei = none := by decide
example : kudosAcceptOwner kudosInit 0 = none := by decide
end LeanVerify
