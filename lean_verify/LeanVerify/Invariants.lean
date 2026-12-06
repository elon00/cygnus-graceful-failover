import LeanVerify.Transitions
namespace LeanVerify
def cygnus_graceful_failoverSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cygnus_graceful_failoverMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
