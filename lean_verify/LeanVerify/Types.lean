-- Grounded in satosh (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def satoshUnitCostWei : Nat := 1
def satoshMaxCap : Nat := 10000
def satoshDecimals : Nat := 9
inductive SatoshErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
