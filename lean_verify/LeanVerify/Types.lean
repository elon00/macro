-- Grounded in macro (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def macroUnitCostWei : Nat := 1
def macroMaxCap : Nat := 10000
def macroDecimals : Nat := 9
inductive MacroErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
