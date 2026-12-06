import LeanVerify.Invariants
namespace LeanVerify
theorem chile_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : chile_sovereign_aiExecute st n c sig = none := by
  simp [chile_sovereign_aiExecute, hP]

theorem chile_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    chile_sovereign_aiExecute st n c false = none := by
  simp [chile_sovereign_aiExecute]

theorem chile_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : chile_sovereign_aiExecute st n c sig = none := by
  unfold chile_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
