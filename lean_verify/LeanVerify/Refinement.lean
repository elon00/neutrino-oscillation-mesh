import LeanVerify.Correctness
namespace LeanVerify
def neutrino_oscillation_meshInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (neutrino_oscillation_meshMint neutrino_oscillation_meshInit 2 (2 * neutrino_oscillation_meshUnitCostWei)).isSome = true := by decide
example : neutrino_oscillation_meshMint { neutrino_oscillation_meshInit with locked := 2 } 1 neutrino_oscillation_meshUnitCostWei = none := by decide
example : neutrino_oscillation_meshAcceptOwner neutrino_oscillation_meshInit 0 = none := by decide
end LeanVerify
