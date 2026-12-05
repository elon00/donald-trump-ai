import LeanVerify.Invariants
namespace LeanVerify
theorem donald_trump_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : donald_trump_aiMint st amt val = none := by
  simp [donald_trump_aiMint, hLock]

theorem donald_trump_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * donald_trump_aiUnitCostWei) : donald_trump_aiMint st amt val = none := by
  unfold donald_trump_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem donald_trump_ai_zero_owner_rejected (st : ContractState) :
    donald_trump_aiAcceptOwner st 0 = none := by
  simp [donald_trump_aiAcceptOwner]
end LeanVerify
