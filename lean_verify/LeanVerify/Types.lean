-- Grounded in shibx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def shibxUnitCostWei : Nat := 1
def shibxMaxCap : Nat := 10000
def shibxDecimals : Nat := 9
inductive ShibxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
