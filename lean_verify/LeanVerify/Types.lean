-- Grounded in cygnus-graceful-failover (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cygnus_graceful_failoverUnitCostWei : Nat := 100000
def cygnus_graceful_failoverMaxCap : Nat := 10000
def cygnus_graceful_failoverDecimals : Nat := 18
inductive CygnusGracefulFailoverErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
