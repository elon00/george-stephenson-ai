import LeanVerify.Correctness
namespace LeanVerify
def george_stephenson_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (george_stephenson_aiDisburse george_stephenson_aiInitReserve 7 200).isSome = true := by decide
example : george_stephenson_aiDisburse george_stephenson_aiInitReserve 9 200 = none := by decide
example : george_stephenson_aiDisburse george_stephenson_aiInitReserve 7 600 = none := by decide
end LeanVerify
