import LeanVerify.Correctness
namespace LeanVerify
def firewallx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (firewallx_runMint firewallx_runInit 2 (2 * firewallx_runUnitCostWei)).isSome = true := by decide
example : firewallx_runMint { firewallx_runInit with locked := 2 } 1 firewallx_runUnitCostWei = none := by decide
example : firewallx_runAcceptOwner firewallx_runInit 0 = none := by decide
end LeanVerify
