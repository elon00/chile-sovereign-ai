import LeanVerify.Transitions
namespace LeanVerify
def chile_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= chile_sovereign_aiQuotaCap
end LeanVerify
