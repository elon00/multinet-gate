import LeanVerify.Correctness
namespace LeanVerify
def multinet_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (multinet_gateMint multinet_gateInit 2 (2 * multinet_gateUnitCostWei)).isSome = true := by decide
example : multinet_gateMint { multinet_gateInit with locked := 2 } 1 multinet_gateUnitCostWei = none := by decide
example : multinet_gateAcceptOwner multinet_gateInit 0 = none := by decide
end LeanVerify
