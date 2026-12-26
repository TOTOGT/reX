import Mathlib
import CutMatWit7Base
namespace CutFolded
open ShortcutSelection
theorem wit7_row16 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 16 = true := by decide +kernel
theorem wit7_row17 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 17 = true := by decide +kernel
theorem wit7_row18 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 18 = true := by decide +kernel
theorem wit7_row19 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 19 = true := by decide +kernel

end CutFolded
