import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_secret_private_computeInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_secret_private_computeMint qmoosa_secret_private_computeInit 2 (2 * qmoosa_secret_private_computeUnitCostWei)).isSome = true := by decide
example : qmoosa_secret_private_computeMint { qmoosa_secret_private_computeInit with locked := 2 } 1 qmoosa_secret_private_computeUnitCostWei = none := by decide
example : qmoosa_secret_private_computeAcceptOwner qmoosa_secret_private_computeInit 0 = none := by decide
end LeanVerify
