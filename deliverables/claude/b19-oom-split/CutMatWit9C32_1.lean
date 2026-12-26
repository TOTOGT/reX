import Mathlib
import CutMatWit9D32
namespace CutFolded
open ShortcutSelection
theorem P9_b32_1 : ∀ t < 128, P9 wit9_32 32 (t + 128 * 1) := by decide +kernel
end CutFolded
