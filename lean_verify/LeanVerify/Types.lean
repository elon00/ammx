-- Grounded in ammx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ammxUnitCostWei : Nat := 1
def ammxMaxCap : Nat := 10000
def ammxDecimals : Nat := 9
inductive AmmxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
