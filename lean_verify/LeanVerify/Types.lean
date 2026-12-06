-- Grounded in whispr-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def whispr_lensUnitCostWei : Nat := 100000
def whispr_lensMaxCap : Nat := 10000
def whispr_lensDecimals : Nat := 18
inductive WhisprLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
