import LeanVerify.State
namespace LeanVerify
def cygnus_graceful_failoverMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * cygnus_graceful_failoverUnitCostWei then none
  else if st.totalSupply + amount > cygnus_graceful_failoverMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def cygnus_graceful_failoverAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
