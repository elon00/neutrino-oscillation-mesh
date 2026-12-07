import LeanVerify.Invariants
namespace LeanVerify
theorem neutrino_oscillation_mesh_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : neutrino_oscillation_meshMint st amt val = none := by
  simp [neutrino_oscillation_meshMint, hLock]

theorem neutrino_oscillation_mesh_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * neutrino_oscillation_meshUnitCostWei) : neutrino_oscillation_meshMint st amt val = none := by
  unfold neutrino_oscillation_meshMint
  simp [Nat.not_le_of_lt hUnder]

theorem neutrino_oscillation_mesh_zero_owner_rejected (st : ContractState) :
    neutrino_oscillation_meshAcceptOwner st 0 = none := by
  simp [neutrino_oscillation_meshAcceptOwner]
end LeanVerify
