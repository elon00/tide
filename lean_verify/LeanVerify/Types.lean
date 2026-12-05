-- Grounded in tide (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tideUnitCostWei : Nat := 1
def tideMaxCap : Nat := 10000
def tideDecimals : Nat := 9
inductive TideErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
