import LeanVerify.Invariants
namespace LeanVerify
theorem arthur_kornberg_ai_curve_price_nonzero (supply : Nat) :
    arthur_kornberg_aiCurvePrice supply > 0 := by
  unfold arthur_kornberg_aiCurvePrice arthur_kornberg_aiInitialPrice
  omega

theorem arthur_kornberg_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : arthur_kornberg_aiDisburse st caller amt = none := by
  simp [arthur_kornberg_aiDisburse, hAuth]

theorem arthur_kornberg_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : arthur_kornberg_aiDisburse st caller amt = none := by
  unfold arthur_kornberg_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
