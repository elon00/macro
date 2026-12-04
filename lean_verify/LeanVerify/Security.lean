import LeanVerify.Invariants
namespace LeanVerify
theorem macro_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : macroMint st amt val = none := by
  simp [macroMint, hLock]

theorem macro_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * macroUnitCostWei) : macroMint st amt val = none := by
  unfold macroMint
  simp [Nat.not_le_of_lt hUnder]

theorem macro_zero_owner_rejected (st : ContractState) :
    macroAcceptOwner st 0 = none := by
  simp [macroAcceptOwner]
end LeanVerify
