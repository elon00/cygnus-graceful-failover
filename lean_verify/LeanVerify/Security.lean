import LeanVerify.Invariants
namespace LeanVerify
theorem cygnus_graceful_failover_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cygnus_graceful_failoverMint st amt val = none := by
  simp [cygnus_graceful_failoverMint, hLock]

theorem cygnus_graceful_failover_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cygnus_graceful_failoverUnitCostWei) : cygnus_graceful_failoverMint st amt val = none := by
  unfold cygnus_graceful_failoverMint
  simp [Nat.not_le_of_lt hUnder]

theorem cygnus_graceful_failover_zero_owner_rejected (st : ContractState) :
    cygnus_graceful_failoverAcceptOwner st 0 = none := by
  simp [cygnus_graceful_failoverAcceptOwner]
end LeanVerify
