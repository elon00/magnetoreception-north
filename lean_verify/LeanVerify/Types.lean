-- Grounded in magnetoreception-north (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def magnetoreception_northUnitCostWei : Nat := 100000
def magnetoreception_northMaxCap : Nat := 10000
def magnetoreception_northDecimals : Nat := 18
inductive MagnetoreceptionNorthErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
