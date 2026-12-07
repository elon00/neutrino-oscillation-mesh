import LeanVerify.Transitions
namespace LeanVerify
def neutrino_oscillation_meshSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= neutrino_oscillation_meshMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
