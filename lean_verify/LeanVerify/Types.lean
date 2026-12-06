-- Grounded in repstake-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def repstake_kitUnitCostWei : Nat := 100000
def repstake_kitMaxCap : Nat := 10000
def repstake_kitDecimals : Nat := 18
inductive RepstakeKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
