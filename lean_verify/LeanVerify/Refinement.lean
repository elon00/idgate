import LeanVerify.Correctness
namespace LeanVerify
def idgateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (idgateMint idgateInit 2 (2 * idgateUnitCostWei)).isSome = true := by decide
example : idgateMint { idgateInit with locked := 2 } 1 idgateUnitCostWei = none := by decide
example : idgateAcceptOwner idgateInit 0 = none := by decide
end LeanVerify
