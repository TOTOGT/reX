import Mathlib
import CutMatWit8Base
namespace CutFolded
open ShortcutSelection
theorem P8_b32 : ∀ t < 256, P8 wit8_32 32 t := by decide +kernel
theorem P8_b33 : ∀ t < 256, P8 wit8_33 33 t := by decide +kernel
theorem P8_b34 : ∀ t < 256, P8 wit8_34 34 t := by decide +kernel
theorem P8_b35 : ∀ t < 256, P8 wit8_35 35 t := by decide +kernel

end CutFolded
