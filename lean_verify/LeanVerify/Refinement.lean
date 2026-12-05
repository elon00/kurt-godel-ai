import LeanVerify.Correctness
namespace LeanVerify
def kurt_godel_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (kurt_godel_aiDisburse kurt_godel_aiInitReserve 7 200).isSome = true := by decide
example : kurt_godel_aiDisburse kurt_godel_aiInitReserve 9 200 = none := by decide
example : kurt_godel_aiDisburse kurt_godel_aiInitReserve 7 600 = none := by decide
end LeanVerify
