import LeanVerify.State
namespace LeanVerify
def asimov_three_laws_guardMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * asimov_three_laws_guardUnitCostWei then none
  else if st.totalSupply + amount > asimov_three_laws_guardMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def asimov_three_laws_guardAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
