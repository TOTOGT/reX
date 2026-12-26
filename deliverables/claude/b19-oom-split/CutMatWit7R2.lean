import Mathlib
import CutMatWit7Base
namespace CutFolded
open ShortcutSelection
theorem wit7_row8 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 8 = true := by decide +kernel
theorem wit7_row9 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 9 = true := by decide +kernel
theorem wit7_row10 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 10 = true := by decide +kernel
theorem wit7_row11 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 11 = true := by decide +kernel

end CutFolded
