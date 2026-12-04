-- Grounded in physicx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def physicxUnitCostWei : Nat := 100000
def physicxMaxCap : Nat := 10000
def physicxDecimals : Nat := 18
inductive PhysicxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
