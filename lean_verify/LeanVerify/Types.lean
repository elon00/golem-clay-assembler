-- Grounded in golem-clay-assembler (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def golem_clay_assemblerUnitCostWei : Nat := 100000
def golem_clay_assemblerMaxCap : Nat := 10000
def golem_clay_assemblerDecimals : Nat := 18
inductive GolemClayAssemblerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
