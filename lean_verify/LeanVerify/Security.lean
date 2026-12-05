import LeanVerify.Invariants
namespace LeanVerify
theorem curatorx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : curatorx_kitMint st amt val = none := by
  simp [curatorx_kitMint, hLock]

theorem curatorx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * curatorx_kitUnitCostWei) : curatorx_kitMint st amt val = none := by
  unfold curatorx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem curatorx_kit_zero_owner_rejected (st : ContractState) :
    curatorx_kitAcceptOwner st 0 = none := by
  simp [curatorx_kitAcceptOwner]
end LeanVerify
