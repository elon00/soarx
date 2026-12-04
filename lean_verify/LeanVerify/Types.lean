-- Grounded in soarx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def soarxUnitCostWei : Nat := 1
def soarxMaxCap : Nat := 10000
def soarxDecimals : Nat := 9
inductive SoarxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
