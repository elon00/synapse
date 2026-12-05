-- Grounded in synapse (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def synapseUnitCostWei : Nat := 1
def synapseMaxCap : Nat := 10000
def synapseDecimals : Nat := 9
inductive SynapseErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
