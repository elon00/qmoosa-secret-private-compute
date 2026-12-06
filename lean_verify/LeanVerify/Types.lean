-- Grounded in qmoosa-secret-private-compute (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, src/contract.rs)
namespace LeanVerify
def qmoosa_secret_private_computeUnitCostWei : Nat := 100000
def qmoosa_secret_private_computeMaxCap : Nat := 10000
def qmoosa_secret_private_computeDecimals : Nat := 9
inductive QmoosaSecretPrivateComputeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
