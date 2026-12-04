-- Grounded in blend (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def blendUnitCostWei : Nat := 1
def blendMaxCap : Nat := 10000
def blendDecimals : Nat := 9
inductive BlendErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
