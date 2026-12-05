import LeanVerify.Invariants
namespace LeanVerify
theorem soarx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : soarxMint st amt val = none := by
  simp [soarxMint, hLock]

theorem soarx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * soarxUnitCostWei) : soarxMint st amt val = none := by
  unfold soarxMint
  simp [Nat.not_le_of_lt hUnder]

theorem soarx_zero_owner_rejected (st : ContractState) :
    soarxAcceptOwner st 0 = none := by
  simp [soarxAcceptOwner]
end LeanVerify
