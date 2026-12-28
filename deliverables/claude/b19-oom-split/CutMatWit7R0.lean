import Mathlib
import CutMatWit7Base
namespace CutFolded
open ShortcutSelection
theorem wit7_row0 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 0 = true := by decide +kernel
theorem wit7_row1 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 1 = true := by decide +kernel
theorem wit7_row2 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 2 = true := by decide +kernel
theorem wit7_row3 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 3 = true := by decide +kernel

end CutFolded
