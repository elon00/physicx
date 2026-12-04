import LeanVerify.Invariants
namespace LeanVerify
theorem physicx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : physicxMint st amt val = none := by
  simp [physicxMint, hLock]

theorem physicx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * physicxUnitCostWei) : physicxMint st amt val = none := by
  unfold physicxMint
  simp [Nat.not_le_of_lt hUnder]

theorem physicx_zero_owner_rejected (st : ContractState) :
    physicxAcceptOwner st 0 = none := by
  simp [physicxAcceptOwner]
end LeanVerify
