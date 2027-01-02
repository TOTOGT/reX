import Mathlib
import CutMatWit8Base
namespace CutFolded
open ShortcutSelection
theorem P8_b0 : ∀ t < 256, P8 wit8_0 0 t := by decide +kernel
theorem P8_b1 : ∀ t < 256, P8 wit8_1 1 t := by decide +kernel
theorem P8_b2 : ∀ t < 256, P8 wit8_2 2 t := by decide +kernel
theorem P8_b3 : ∀ t < 256, P8 wit8_3 3 t := by decide +kernel

end CutFolded
