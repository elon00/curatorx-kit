import LeanVerify.Correctness
namespace LeanVerify
def curatorx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (curatorx_kitMint curatorx_kitInit 2 (2 * curatorx_kitUnitCostWei)).isSome = true := by decide
example : curatorx_kitMint { curatorx_kitInit with locked := 2 } 1 curatorx_kitUnitCostWei = none := by decide
example : curatorx_kitAcceptOwner curatorx_kitInit 0 = none := by decide
end LeanVerify
