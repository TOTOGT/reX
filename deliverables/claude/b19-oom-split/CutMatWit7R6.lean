import Mathlib
import CutMatWit7Base
namespace CutFolded
open ShortcutSelection
theorem wit7_row24 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 24 = true := by decide +kernel
theorem wit7_row25 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 25 = true := by decide +kernel
theorem wit7_row26 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 26 = true := by decide +kernel
theorem wit7_row27 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 27 = true := by decide +kernel

end CutFolded
