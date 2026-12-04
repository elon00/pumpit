-- Grounded in pumpit (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pumpitUnitCostWei : Nat := 1
def pumpitMaxCap : Nat := 10000
def pumpitDecimals : Nat := 9
inductive PumpitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
