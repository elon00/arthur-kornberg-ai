import LeanVerify.Transitions
namespace LeanVerify
def arthur_kornberg_aiCurvePrice (supply : Nat) : Nat :=
  arthur_kornberg_aiInitialPrice + arthur_kornberg_aiSlope * supply
end LeanVerify
