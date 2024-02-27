(* ::Package:: *)

BeginPackage["WickALF`"]
Remove["WickALF`*"]
addFermion::usage = "adds a fermion operator, specified as \!\(\*SubscriptBox[\(c\), \(site, color\)]\)[time], or Dag[\!\(\*SubscriptBox[\(c\), \(site, color\)]\)[time]], omitting the time index also works."
Dag::usage = "conjugate, acts on scalars and fermions, as Dag[\!\(\*SubscriptBox[\(c\), \(site, color\)]\)[time]]"
WickD::usage = "Decomposes an fermion operator Product, given as \!\(\*SubscriptBox[\(c\), \(i, a\)]\)[t]\[CenterDot]\!\(\*SubscriptBox[\(c\), \(j, b\)]\)[0], or alternatively CenterDot[\!\(\*SubscriptBox[\(c\), \(i, a\)]\)[t],\!\(\*SubscriptBox[\(c\), \(j, b\)]\)[0]]"
\[Dagger]::usage = "display format for creation operators"
(*gIndex::usage ="index of site"*)
alfForm::usage="alf form of correlations"
GF::usage="greens function"
T::usage="time point"
Gt0::usage ="correlator, ALF"
G00::usage = "correlator, ALF"
Gtt::usage ="correlator, ALF"
G0t::usage = "correlator, ALF"
GR::usage = "correlator, ALF"
GRC::usage= "correlator, ALF"
GFT;
G;
Gp;

Begin["Private`"]
(*fermion tag*)
ferimonQ;
addFermion[c_]:=Module[{k},
 fermionQ[Subscript[c, a_,b_]]:=True;
fermionQ[Subscript[c, a_,b_][t_]]:=True;
 fermionQ[c]:=True;
 fermionQ[SuperDagger[Subscript[c, a_,b_]]]:=True;
fermionQ[SuperDagger[Subscript[c, a_,b_]][t_]]:=True;
];
ClearAll[CenterDot]
ClearAll[SuperDagger]

Dag[x_]:=SuperDagger[x]
SuperDagger[Subscript[x_,a_,b_][t_]]:=SuperDagger[Subscript[x,a,b]][t]
(*Subscript[HoldPattern[SuperDagger[x_]],a_,b_]:=SuperDagger[Subscript[x,a,b]]*)
SuperDagger/: Subscript[HoldPattern[SuperDagger[x_]],a_,b_] := SuperDagger[Subscript[x,a,b]]

(*define operator products*)
SetAttributes[CenterDot,{Flat}]
Verbatim[CenterDot][x_]:=x

CenterDot[x_,y_+z__]:=CenterDot[x,y]+CenterDot[x,Plus[z]];
CenterDot[y_+z__,x_]:=CenterDot[y,x]+CenterDot[Plus[z],x];
CenterDot[a___,(k_:1) HoldPattern[CenterDot[x__]],b___]:= CenterDot[k,a,x,b];
Verbatim[CenterDot][p___,y_ z_,q___]:=y CenterDot[p,z,q]/;(Not[MatchQ[fermionQ[y],True]]);
Verbatim[CenterDot][p___,y_ ,q___]:=y CenterDot[p,q]/;(Not[MatchQ[fermionQ[y],True]]);



Format[gIndex[c_,i_],StandardForm]=Subscript[i,c];
Format[HoldPattern[SuperDagger[Subscript[x_, i_,j_]]],StandardForm]:=Subscript[Superscript[x,\[Dagger]], i,j]/;(MatchQ[fermionQ[Subscript[x, i,j]],True])
Format[HoldPattern[SuperDagger[Subscript[x_, i_,j_][t_]]],StandardForm]:=Subscript[Superscript[x,\[Dagger]], i,j][t]/;(MatchQ[fermionQ[Subscript[x, i,j]],True])
SuperDagger[HoldPattern[CenterDot[x__]]]:=CenterDot[Sequence@@(SuperDagger/@Reverse[{x}])];
SuperDagger[x_ y_]:= Conjugate[x] SuperDagger[y]/;(Not[MatchQ[fermionQ[x],True]] && FreeQ[x,CenterDot] &&FreeQ[x,Pattern]);
SuperDagger[x_ ]:= Conjugate[x]/;(Not[MatchQ[fermionQ[x],True]] && FreeQ[x,CenterDot]&&FreeQ[x,Pattern]);
SuperDagger[x_+y_]:=SuperDagger[x]+SuperDagger[y];
SuperDagger[SuperDagger[x_]]:=x



(*Wick Decomposer*)
ClearAll[WickD]
SetAttributes[WickD,{}];
WickD[x_/;(FreeQ[x,CenterDot]&&Not[MatchQ[fermionQ[x],True]])]:=x;
WickD[a_+b_]:=WickD[a]+WickD[b];
WickD[HoldPattern[(x_/;(FreeQ[x,CenterDot]&&Not[MatchQ[fermionQ[x],True]])) Verbatim[CenterDot][z__]]]:=x WickD[CenterDot[z]];
WickD[HoldPattern[CenterDot[a_/;FreeQ[a,CenterDot],b_/;FreeQ[b,CenterDot]]]]:= GF[a,b];
WickD[CenterDot[]]:=1
WickD[HoldPattern[CenterDot[x_/;FreeQ[x,CenterDot]]]]:=0
WickD[exp:Verbatim[CenterDot][z__]]:=Plus@@((WickD[exp[[1]]\[CenterDot]exp[[#]]] Power[-1,#]WickD[CenterDot[Delete[exp,{{1},{#}}]]])&/@Range[2,Length[exp]]);


(*MyDelta[{a_,i_},{b_,j_}]:= If[a===b && i===j , 1,0]*)
MyDelta[{a_,i_},{b_,j_}]:= If[a===b , KroneckerDelta[i,j],0]


(*GFT[SuperDagger[Subscript[c_, i_,s_:0][T1_]],SuperDagger[Subscript[b_, j_,t2_:0][T2_]  ]]:=0
GFT[Subscript[c_, i_,s_:0][T1_], Subscript[b_, j_,t2_:0][T2_]    ]:=0
GFT[SuperDagger[Subscript[c_, i_,s_:0][T1_]],Subscript[b_, j_,t2_:0][T2_]  ]:=Inactive[GF][SuperDagger[Subscript[c, i,s][T1]],Subscript[b, j,t2][T2]  ]
GFT[Subscript[c_, i_,s_:0][T1_],SuperDagger[Subscript[b_, j_,t2_:0][T2_]]    ]:=Inactive[GF][Subscript[c, i,s][T1],SuperDagger[Subscript[b, j,t2][T2]]    ]*)
(*GFT[Dag[Subscript[c_, i_,s_:0][T1_]],Subscript[b_, j_,t2_:0][T2_]  ]:=G[Subscript[i,s,T1], Subscript[j,t2,T2]]
GFT[Subscript[c_, i_,s_:0][T1_],Dag[Subscript[b_, j_,t2_:0][T2_]]    ]:=Gp[Subscript[i,s,T1], Subscript[j,t2,T2]]*)

ClearAll[GF];
SetAttributes[GF,{}];

GF[SuperDagger[Subscript[c_, i_,s_:0]],Subscript[b_, j_,t2_:0]           ]:=If[MatchQ[s,t2],GRC[gIndex[c,i],gIndex[b,j],s],0];
GF[Subscript[c_, i_,s_:0],SuperDagger[Subscript[b_, j_,t2_:0]]             ]:=If[MatchQ[s,t2],GR[gIndex[c,i],gIndex[b,j],s],0];


GF[SuperDagger[Subscript[c_, i_,s_:0]][T],Subscript[b_, j_,t2_:0][T]]:=If[MatchQ[s,t2],MyDelta[{c,i},{b,j}]-Gtt[gIndex[b,j],gIndex[c,i],s],0];
GF[SuperDagger[Subscript[c_, i_,s_:0]][T],Subscript[b_, j_,t2_:0][0]]:=If[MatchQ[s,t2],-G0t[gIndex[b,j],gIndex[c,i],s],0];
GF[SuperDagger[Subscript[c_, i_,s_:0]][0],Subscript[b_, j_,t2_:0][T]]:=If[MatchQ[s,t2],-Gt0[gIndex[b,j],gIndex[c,i],s],0];
GF[SuperDagger[Subscript[c_, i_,s_:0]][0],Subscript[b_, j_,t2_:0][0]]:=If[MatchQ[s,t2],MyDelta[{c,i},{b,j}]-G00[gIndex[b,j],gIndex[c,i],s],0];

GF[Subscript[b_, j_,t2_:0][T], SuperDagger[Subscript[c_, i_,s_:0]][T]]:=If[MatchQ[s,t2],Gtt[gIndex[b,j],gIndex[c,i],s],0];
GF[Subscript[b_, j_,t2_:0][T], SuperDagger[Subscript[c_, i_,s_:0]][0]]:=If[MatchQ[s,t2],Gt0[gIndex[b,j],gIndex[c,i],s],0];
GF[Subscript[b_, j_,t2_:0][0], SuperDagger[Subscript[c_, i_,s_:0]][T]]:=If[MatchQ[s,t2],G0t[gIndex[b,j],gIndex[c,i],s],0];
GF[Subscript[b_, j_,t2_:0][0], SuperDagger[Subscript[c_, i_,s_:0]][0]]:=If[MatchQ[s,t2],G00[gIndex[b,j],gIndex[c,i],s],0];
GF[x_,y_]:=0;


Options[alfForm]={ifRetain->"no",SUN->"no",setDeltaToZero->"no"};
alfForm[x_,OptionsPattern[]] := 
Module[{rules1,rules2,rules3},
rules2={};
rules3={};
rules1=If[MatchQ[OptionValue[ifRetain],"no"],
{gIndex[c_,j_]:> Symbol[ToString[j]]},
{gIndex[c_,j_]:> Symbol[ToString[j]<>ToString[c]]}];
If[MatchQ[OptionValue[SUN],"yes"],
rules2= (Rule[#[a1_,a2_,a3_],#[a1,a2,1]])&/@{GR,GRC,G00,Gtt,G0t,Gt0};Nothing];
If[MatchQ[OptionValue[setDeltaToZero],"yes"],
rules3= {Rule[KroneckerDelta[i_,j_],0]};Nothing];

x //.rules1//.rules2 //.rules3 // FullSimplify // FortranForm
]

End[]
EndPackage[]
