import Mathlib
import CutMatWit7Base
namespace CutFolded
open ShortcutSelection
theorem wit7_row12 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 12 = true := by decide +kernel
theorem wit7_row13 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 13 = true := by decide +kernel
theorem wit7_row14 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 14 = true := by decide +kernel
theorem wit7_row15 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 15 = true := by decide +kernel

end CutFolded
