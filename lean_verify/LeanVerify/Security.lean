import LeanVerify.Invariants
namespace LeanVerify
theorem catholic_fathers_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : catholic_fathers_aiMint st amt val = none := by
  simp [catholic_fathers_aiMint, hLock]

theorem catholic_fathers_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * catholic_fathers_aiUnitCostWei) : catholic_fathers_aiMint st amt val = none := by
  unfold catholic_fathers_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem catholic_fathers_ai_zero_owner_rejected (st : ContractState) :
    catholic_fathers_aiAcceptOwner st 0 = none := by
  simp [catholic_fathers_aiAcceptOwner]
end LeanVerify
