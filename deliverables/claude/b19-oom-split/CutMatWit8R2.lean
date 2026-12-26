import Mathlib
import CutMatWit8Base
namespace CutFolded
open ShortcutSelection
theorem P8_b8 : ∀ t < 256, P8 wit8_8 8 t := by decide +kernel
theorem P8_b9 : ∀ t < 256, P8 wit8_9 9 t := by decide +kernel
theorem P8_b10 : ∀ t < 256, P8 wit8_10 10 t := by decide +kernel
theorem P8_b11 : ∀ t < 256, P8 wit8_11 11 t := by decide +kernel

end CutFolded
