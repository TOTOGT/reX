import Mathlib
import CutMatWit7Base
namespace CutFolded
open ShortcutSelection
theorem wit7_row28 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 28 = true := by decide +kernel
theorem wit7_row29 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 29 = true := by decide +kernel
theorem wit7_row30 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 30 = true := by decide +kernel
theorem wit7_row31 : witRow 39 7 (fun b t => wit_39_7.getD (b * 128 + t) 0) 31 = true := by decide +kernel

end CutFolded
