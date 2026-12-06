import LeanVerify.Invariants
namespace LeanVerify
theorem somalia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : somalia_sovereign_aiExecute st n c sig = none := by
  simp [somalia_sovereign_aiExecute, hP]

theorem somalia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    somalia_sovereign_aiExecute st n c false = none := by
  simp [somalia_sovereign_aiExecute]

theorem somalia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : somalia_sovereign_aiExecute st n c sig = none := by
  unfold somalia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
