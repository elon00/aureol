import LeanVerify.Invariants
namespace LeanVerify
theorem aureol_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aureolMint st amt val = none := by
  simp [aureolMint, hLock]

theorem aureol_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aureolUnitCostWei) : aureolMint st amt val = none := by
  unfold aureolMint
  simp [Nat.not_le_of_lt hUnder]

theorem aureol_zero_owner_rejected (st : ContractState) :
    aureolAcceptOwner st 0 = none := by
  simp [aureolAcceptOwner]
end LeanVerify
