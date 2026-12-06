import LeanVerify.Transitions
namespace LeanVerify
def somalia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= somalia_sovereign_aiQuotaCap
end LeanVerify
