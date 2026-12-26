import Mathlib
import CutMatWit9D16
namespace CutFolded
open ShortcutSelection
theorem P9_b16_2 : ∀ t < 128, P9 wit9_16 16 (t + 128 * 2) := by decide +kernel
end CutFolded
