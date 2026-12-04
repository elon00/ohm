-- Grounded in ohm (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ohmUnitCostWei : Nat := 1
def ohmMaxCap : Nat := 10000
def ohmDecimals : Nat := 9
inductive OhmErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
