-- Grounded in kudos (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kudosUnitCostWei : Nat := 100000
def kudosMaxCap : Nat := 10000
def kudosDecimals : Nat := 18
inductive KudosErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
