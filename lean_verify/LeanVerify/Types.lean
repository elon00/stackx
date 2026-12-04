-- Grounded in stackx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stackxUnitCostWei : Nat := 1
def stackxMaxCap : Nat := 10000
def stackxDecimals : Nat := 9
inductive StackxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
