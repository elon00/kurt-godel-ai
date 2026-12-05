import LeanVerify.Invariants
namespace LeanVerify
theorem kurt_godel_ai_curve_price_nonzero (supply : Nat) :
    kurt_godel_aiCurvePrice supply > 0 := by
  unfold kurt_godel_aiCurvePrice kurt_godel_aiInitialPrice
  omega

theorem kurt_godel_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : kurt_godel_aiDisburse st caller amt = none := by
  simp [kurt_godel_aiDisburse, hAuth]

theorem kurt_godel_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : kurt_godel_aiDisburse st caller amt = none := by
  unfold kurt_godel_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
