import LeanVerify.Invariants
namespace LeanVerify
theorem firewallx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : firewallx_runMint st amt val = none := by
  simp [firewallx_runMint, hLock]

theorem firewallx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * firewallx_runUnitCostWei) : firewallx_runMint st amt val = none := by
  unfold firewallx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem firewallx_run_zero_owner_rejected (st : ContractState) :
    firewallx_runAcceptOwner st 0 = none := by
  simp [firewallx_runAcceptOwner]
end LeanVerify
