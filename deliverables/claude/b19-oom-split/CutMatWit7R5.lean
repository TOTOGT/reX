import Mathlib
import CutMatWit7Base
namespace CutFolded
open ShortcutSelection
theorem wit7_row20 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 20 = true := by decide +kernel
theorem wit7_row21 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 21 = true := by decide +kernel
theorem wit7_row22 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 22 = true := by decide +kernel
theorem wit7_row23 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 23 = true := by decide +kernel

end CutFolded
