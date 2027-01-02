import Mathlib
import CutMatWit8Base
namespace CutFolded
open ShortcutSelection
theorem P8_b4 : ∀ t < 256, P8 wit8_4 4 t := by decide +kernel
theorem P8_b5 : ∀ t < 256, P8 wit8_5 5 t := by decide +kernel
theorem P8_b6 : ∀ t < 256, P8 wit8_6 6 t := by decide +kernel
theorem P8_b7 : ∀ t < 256, P8 wit8_7 7 t := by decide +kernel

end CutFolded
