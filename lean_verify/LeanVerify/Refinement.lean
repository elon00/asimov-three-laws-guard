import LeanVerify.Correctness
namespace LeanVerify
def asimov_three_laws_guardInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (asimov_three_laws_guardMint asimov_three_laws_guardInit 2 (2 * asimov_three_laws_guardUnitCostWei)).isSome = true := by decide
example : asimov_three_laws_guardMint { asimov_three_laws_guardInit with locked := 2 } 1 asimov_three_laws_guardUnitCostWei = none := by decide
example : asimov_three_laws_guardAcceptOwner asimov_three_laws_guardInit 0 = none := by decide
end LeanVerify
