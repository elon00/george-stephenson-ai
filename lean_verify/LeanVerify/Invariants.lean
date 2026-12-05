import LeanVerify.Transitions
namespace LeanVerify
def george_stephenson_aiCurvePrice (supply : Nat) : Nat :=
  george_stephenson_aiInitialPrice + george_stephenson_aiSlope * supply
end LeanVerify
