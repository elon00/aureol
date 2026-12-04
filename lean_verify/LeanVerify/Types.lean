-- Grounded in aureol (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def aureolUnitCostWei : Nat := 1
def aureolMaxCap : Nat := 10000
def aureolDecimals : Nat := 9
inductive AureolErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
