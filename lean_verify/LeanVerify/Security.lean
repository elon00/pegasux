import LeanVerify.Invariants
namespace LeanVerify
theorem pegasux_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pegasuxMint st amt val = none := by
  simp [pegasuxMint, hLock]

theorem pegasux_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pegasuxUnitCostWei) : pegasuxMint st amt val = none := by
  unfold pegasuxMint
  simp [Nat.not_le_of_lt hUnder]

theorem pegasux_zero_owner_rejected (st : ContractState) :
    pegasuxAcceptOwner st 0 = none := by
  simp [pegasuxAcceptOwner]
end LeanVerify
