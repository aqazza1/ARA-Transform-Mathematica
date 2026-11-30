ARA Transform Package - Installable Version
================================================

Package name:
    ARA_Transform_Package

Main definition:
    G_n[f(t)](s) = s ∫_0^∞ t^(n-1) e^(-s t) f(t) dt,  s > 0.

Installation:
1. Extract this ZIP file to any folder.
2. In Mathematica, run:

    Get["FULL_PATH_TO_EXTRACTED_FOLDER/InstallARA.wls"]

Example:
    Get["C:/Users/YourName/Downloads/ARA_Transform_Package_Installable/InstallARA.wls"]

3. Then load the package using:

    Needs["ARA_Transform_Package`"]

Main commands:
    ARATransform[f, t, s, n]
    ARAFirstFive[f, t, s]
    ARAFirstFiveGrid[f, t, s]
    ARABasicTable[t, s, n]
    ARAConvergenceCheck[f, t, s, n]
    ARARegionOfConvergence[f, t, s, n]

Test:
    Needs["ARA_Transform_Package`"]
    ARATransform[Exp[a t], t, s, 1, Assumptions -> s > a && a > 0]
