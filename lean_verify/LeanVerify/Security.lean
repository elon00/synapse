import LeanVerify.Invariants
namespace LeanVerify
theorem synapse_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : synapseMint st amt val = none := by
  simp [synapseMint, hLock]

theorem synapse_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * synapseUnitCostWei) : synapseMint st amt val = none := by
  unfold synapseMint
  simp [Nat.not_le_of_lt hUnder]

theorem synapse_zero_owner_rejected (st : ContractState) :
    synapseAcceptOwner st 0 = none := by
  simp [synapseAcceptOwner]
end LeanVerify
