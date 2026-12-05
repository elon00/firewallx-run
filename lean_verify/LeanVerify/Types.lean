-- Grounded in firewallx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def firewallx_runUnitCostWei : Nat := 100000
def firewallx_runMaxCap : Nat := 10000
def firewallx_runDecimals : Nat := 18
inductive FirewallxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
