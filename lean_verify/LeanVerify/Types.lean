-- Grounded in pegasux (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pegasuxUnitCostWei : Nat := 1
def pegasuxMaxCap : Nat := 10000
def pegasuxDecimals : Nat := 9
inductive PegasuxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
