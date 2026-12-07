-- Grounded in neutrino-oscillation-mesh (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def neutrino_oscillation_meshUnitCostWei : Nat := 100000
def neutrino_oscillation_meshMaxCap : Nat := 10000
def neutrino_oscillation_meshDecimals : Nat := 18
inductive NeutrinoOscillationMeshErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
