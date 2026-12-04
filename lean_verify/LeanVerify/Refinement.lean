import LeanVerify.Correctness
namespace LeanVerify
def synapseInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (synapseMint synapseInit 2 (2 * synapseUnitCostWei)).isSome = true := by decide
example : synapseMint { synapseInit with locked := 2 } 1 synapseUnitCostWei = none := by decide
example : synapseAcceptOwner synapseInit 0 = none := by decide
end LeanVerify
