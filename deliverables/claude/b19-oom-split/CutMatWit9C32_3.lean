import Mathlib
import CutMatWit9D32
namespace CutFolded
open ShortcutSelection
theorem P9_b32_3 : ∀ t < 128, P9 wit9_32 32 (t + 128 * 3) := by decide +kernel
end CutFolded
