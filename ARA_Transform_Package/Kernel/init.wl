(* ::Package:: *)

BeginPackage["ARA_Transform_Package`"];

ARATransform::usage =
"ARATransform[f, t, s, n] computes the nth-order ARA transform:
 G_n[f(t)](s)=s Integrate[t^(n-1) Exp[-s t] f(t), {t,0,Infinity}], s>0.";

ARAFirstFive::usage =
"ARAFirstFive[f, t, s] computes the first five ARA transforms of f(t).";

ARAFirstFiveGrid::usage =
"ARAFirstFiveGrid[f, t, s] displays the first five ARA transforms of f(t) in a formatted grid.";

ARABasicTable::usage =
"ARABasicTable[t, s, n] returns a table of ARA transforms for common functions.";

ARAConvergenceCheck::usage =
"ARAConvergenceCheck[f, t, s, n] checks whether the ARA integrand tends to zero as t -> Infinity.";

ARARegionOfConvergence::usage =
"ARARegionOfConvergence[f, t, s, n] attempts to determine symbolic assumptions under which the ARA integral converges.";

Begin["`Private`"];

Options[ARATransform] = {
   Assumptions -> s > 0,
   GenerateConditions -> True,
   FullSimplifyResult -> True
};

ARATransform[f_, t_, s_, n_Integer?Positive, OptionsPattern[]] :=
 Module[{res, ass, gen, simp},
  ass = OptionValue[Assumptions];
  gen = OptionValue[GenerateConditions];
  simp = OptionValue[FullSimplifyResult];

  res = Assuming[ass,
    Integrate[
     s t^(n - 1) Exp[-s t] f,
     {t, 0, Infinity},
     GenerateConditions -> gen
    ]
  ];

  If[simp, FullSimplify[res, ass], res]
];

ARAConvergenceCheck[f_, t_, s_, n_Integer?Positive] :=
 Module[{integrand, lim},
  integrand = t^(n - 1) Exp[-s t] f;
  lim = Assuming[s > 0 && n >= 1, Limit[integrand, t -> Infinity]];
  <|
   "Integrand" -> integrand,
   "LimitAtInfinity" -> lim,
   "BasicConclusion" ->
    If[TrueQ[lim == 0],
     "The integrand vanishes at infinity; convergence is plausible but still depends on local behavior.",
     "The integrand does not clearly vanish at infinity; convergence may fail or require stronger assumptions."
    ]
  |>
];

ARARegionOfConvergence[f_, t_, s_, n_Integer?Positive] :=
 Module[{integrand},
  integrand = s t^(n - 1) Exp[-s t] f;
  Assuming[n >= 1,
   Integrate[integrand, {t, 0, Infinity}, GenerateConditions -> True]
  ]
];

ARAFirstFive[f_, t_, s_, opts : OptionsPattern[ARATransform]] :=
 Table[
  {k, ARATransform[f, t, s, k, opts]},
  {k, 1, 5}
];

ARAFirstFiveGrid[f_, t_, s_, opts : OptionsPattern[ARATransform]] :=
 Grid[
  Prepend[
   ARAFirstFive[f, t, s, opts],
   {"Order n", "G_n[f(t)](s)"}
  ],
  Frame -> All,
  Alignment -> Center
];

ARABasicTable[t_, s_, n_Integer?Positive] :=
 Module[{a, m},
  Grid[
   {
    {"f(t)", "G_n[f(t)](s)"},
    {"1", Gamma[n]/s^(n - 1)},
    {"t^m", Gamma[m + n]/s^(m + n - 1)},
    {"Exp[a t]", s Gamma[n]/(s - a)^n},
    {"Sin[a t]", FullSimplify[
      s Integrate[t^(n - 1) Exp[-s t] Sin[a t], {t, 0, Infinity},
       GenerateConditions -> True],
      s > 0]},
    {"Cos[a t]", FullSimplify[
      s Integrate[t^(n - 1) Exp[-s t] Cos[a t], {t, 0, Infinity},
       GenerateConditions -> True],
      s > 0]},
    {"Sinh[a t]", s Gamma[n]/2 ((s - a)^(-n) - (s + a)^(-n))},
    {"Cosh[a t]", s Gamma[n]/2 ((s - a)^(-n) + (s + a)^(-n))}
   },
   Frame -> All,
   Alignment -> Center
  ]
];

End[];

EndPackage[];
