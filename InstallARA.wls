(* ::Title:: *)
(*ARA Transform Package Installer*)

(* Run this file once in Mathematica. It installs the package into:
   FileNameJoin[{$UserBaseDirectory, "Applications", "ARA_Transform_Package"}]
*)

ClearAll[installARA];

installARA[] := Module[
  {target, sourceDir, currentFile, parentDir},

  currentFile = $InputFileName;

  If[currentFile === "",
    Print["Please run this installer from a saved .wls file using Get[\"full/path/InstallARA.wls\"]."];
    Abort[];
  ];

  parentDir = DirectoryName[currentFile];
  sourceDir = FileNameJoin[{parentDir, "ARA_Transform_Package"}];
  target = FileNameJoin[{$UserBaseDirectory, "Applications", "ARA_Transform_Package"}];

  If[! DirectoryQ[sourceDir],
    Print["Source folder not found: ", sourceDir];
    Abort[];
  ];

  If[DirectoryQ[target], DeleteDirectory[target, DeleteContents -> True]];
  CopyDirectory[sourceDir, target];

  Print["ARA Transform Package installed successfully."];
  Print["Installed at: ", target];
  Print["Load it using:"];
  Print["Needs[\"ARA_Transform_Package`\"]"];
  Print["Test command:"];
  Print["ARATransform[Exp[a t], t, s, 1, Assumptions -> s > a && a > 0]"];
];

installARA[];
