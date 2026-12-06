import LeanVerify.Correctness
namespace LeanVerify
def cygnus_graceful_failoverInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cygnus_graceful_failoverMint cygnus_graceful_failoverInit 2 (2 * cygnus_graceful_failoverUnitCostWei)).isSome = true := by decide
example : cygnus_graceful_failoverMint { cygnus_graceful_failoverInit with locked := 2 } 1 cygnus_graceful_failoverUnitCostWei = none := by decide
example : cygnus_graceful_failoverAcceptOwner cygnus_graceful_failoverInit 0 = none := by decide
end LeanVerify
