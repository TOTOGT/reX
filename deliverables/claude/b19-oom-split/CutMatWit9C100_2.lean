import Mathlib
import CutMatWit9D100
namespace CutFolded
open ShortcutSelection
theorem P9_b100_2 : ∀ t < 128, P9 wit9_100 100 (t + 128 * 2) := by decide +kernel
end CutFolded
