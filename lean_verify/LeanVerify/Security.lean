import LeanVerify.Invariants
namespace LeanVerify
theorem george_stephenson_ai_curve_price_nonzero (supply : Nat) :
    george_stephenson_aiCurvePrice supply > 0 := by
  unfold george_stephenson_aiCurvePrice george_stephenson_aiInitialPrice
  omega

theorem george_stephenson_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : george_stephenson_aiDisburse st caller amt = none := by
  simp [george_stephenson_aiDisburse, hAuth]

theorem george_stephenson_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : george_stephenson_aiDisburse st caller amt = none := by
  unfold george_stephenson_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
