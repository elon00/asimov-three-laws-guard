-- Grounded in asimov-three-laws-guard (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def asimov_three_laws_guardUnitCostWei : Nat := 100000
def asimov_three_laws_guardMaxCap : Nat := 10000
def asimov_three_laws_guardDecimals : Nat := 18
inductive AsimovThreeLawsGuardErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
