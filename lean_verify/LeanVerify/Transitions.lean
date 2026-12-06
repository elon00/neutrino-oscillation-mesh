import LeanVerify.State
namespace LeanVerify
def neutrino_oscillation_meshMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * neutrino_oscillation_meshUnitCostWei then none
  else if st.totalSupply + amount > neutrino_oscillation_meshMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def neutrino_oscillation_meshAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
