import Mathlib
import CutMatWit7Base
namespace CutFolded
open ShortcutSelection
theorem wit7_row4 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 4 = true := by decide +kernel
theorem wit7_row5 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 5 = true := by decide +kernel
theorem wit7_row6 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 6 = true := by decide +kernel
theorem wit7_row7 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 7 = true := by decide +kernel

end CutFolded
