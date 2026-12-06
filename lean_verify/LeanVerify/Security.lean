import LeanVerify.Invariants
namespace LeanVerify
theorem repstake_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : repstake_kitMint st amt val = none := by
  simp [repstake_kitMint, hLock]

theorem repstake_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * repstake_kitUnitCostWei) : repstake_kitMint st amt val = none := by
  unfold repstake_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem repstake_kit_zero_owner_rejected (st : ContractState) :
    repstake_kitAcceptOwner st 0 = none := by
  simp [repstake_kitAcceptOwner]
end LeanVerify
