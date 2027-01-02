import Mathlib
import CutMatWit9D64
namespace CutFolded
open ShortcutSelection
theorem P9_b64_3 : ∀ t < 128, P9 wit9_64 64 (t + 128 * 3) := by decide +kernel
end CutFolded
