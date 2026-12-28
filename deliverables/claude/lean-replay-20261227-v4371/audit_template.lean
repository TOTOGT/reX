import Mathlib
import MODNAME
open Lean Elab Command Meta

#eval show CoreM Unit from do
  let env ← getEnv
  let some idx := env.getModuleIdx? `MODNAME | throwError "no module"
  let mut n := 0
  let mut bad : Array String := #[]
  let std : List Name := [`propext, `Classical.choice, `Quot.sound]
  for nm in env.header.moduleData[idx.toNat]!.constNames do
    if nm.isInternal then continue
    n := n + 1
    let axs ← collectAxioms nm
    let extra := axs.filter (fun a => !(std.contains a))
    if extra.size > 0 then bad := bad.push s!"{nm}: {extra}"
  IO.println s!"AUDIT MODNAME decls={n} nonstd={bad.size}"
  for b in bad.toList.take 5 do IO.println s!"  {b}"
