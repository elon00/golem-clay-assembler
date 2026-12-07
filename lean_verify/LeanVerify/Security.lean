import LeanVerify.Invariants
namespace LeanVerify
theorem golem_clay_assembler_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : golem_clay_assemblerMint st amt val = none := by
  simp [golem_clay_assemblerMint, hLock]

theorem golem_clay_assembler_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * golem_clay_assemblerUnitCostWei) : golem_clay_assemblerMint st amt val = none := by
  unfold golem_clay_assemblerMint
  simp [Nat.not_le_of_lt hUnder]

theorem golem_clay_assembler_zero_owner_rejected (st : ContractState) :
    golem_clay_assemblerAcceptOwner st 0 = none := by
  simp [golem_clay_assemblerAcceptOwner]
end LeanVerify
