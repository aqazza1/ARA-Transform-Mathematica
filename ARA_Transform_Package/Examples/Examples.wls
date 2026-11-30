(* ARA Transform Package - Examples *)

Needs["ARA_Transform_Package`"];

(* Example 1: First-order ARA transform of Exp[a t] *)
ARATransform[Exp[a t], t, s, 1, Assumptions -> s > a && a > 0]

(* Example 2: First five ARA transforms of Sin[a t] *)
ARAFirstFiveGrid[Sin[a t], t, s, Assumptions -> s > 0 && a > 0]

(* Example 3: Basic transform table for n = 3 *)
ARABasicTable[t, s, 3]

(* Example 4: Convergence check *)
ARAConvergenceCheck[Exp[a t], t, s, 2]

(* Example 5: Region of convergence / generated conditions *)
ARARegionOfConvergence[Exp[a t], t, s, 2]
