import LeanVerify.Correctness
namespace LeanVerify
def tideInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tideMint tideInit 2 (2 * tideUnitCostWei)).isSome = true := by decide
example : tideMint { tideInit with locked := 2 } 1 tideUnitCostWei = none := by decide
example : tideAcceptOwner tideInit 0 = none := by decide
end LeanVerify
