import LeanVerify.Correctness
namespace LeanVerify
def arthur_kornberg_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (arthur_kornberg_aiDisburse arthur_kornberg_aiInitReserve 7 200).isSome = true := by decide
example : arthur_kornberg_aiDisburse arthur_kornberg_aiInitReserve 9 200 = none := by decide
example : arthur_kornberg_aiDisburse arthur_kornberg_aiInitReserve 7 600 = none := by decide
end LeanVerify
