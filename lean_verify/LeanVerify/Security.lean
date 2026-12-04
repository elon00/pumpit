import LeanVerify.Invariants
namespace LeanVerify
theorem pumpit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pumpitMint st amt val = none := by
  simp [pumpitMint, hLock]

theorem pumpit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pumpitUnitCostWei) : pumpitMint st amt val = none := by
  unfold pumpitMint
  simp [Nat.not_le_of_lt hUnder]

theorem pumpit_zero_owner_rejected (st : ContractState) :
    pumpitAcceptOwner st 0 = none := by
  simp [pumpitAcceptOwner]
end LeanVerify
