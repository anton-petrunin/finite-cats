input macros
input hatching
input mparrows

verbatimtex
%&latex
\documentclass[a4paper,10pt]{article}
\usepackage{../paper-en}
\begin{document}
etex

filenametemplate "%j-%1c.mps";
prologues:=3;
setarrows(barbedsharp);
linecap:=butt;
%linejoin:=mitered;
%filenametemplate "%j-%1c.svg";
outputformat := "eps";



beginfig(10) 
save u,p,a;
path p[];
u:=1cm;
a:=sqrt(3);

z.o=origin;
z.p=(0,1)*u;
z.A=(a,0)*u;
z.oo=2*z.A;
z.C=3*z.A;
z.ooo=4*z.A;
z.B=5*z.A;
z.oooo=6*z.A;

z.pA=z.p+z.A;
z.z=z.p+z.C;
z.qB=z.p+z.B;
z.q=z.p+z.oooo;

draw z.o--z.oooo--z.q--z.p--cycle;
draw z.A--z.pA;
draw z.C--z.z;
draw z.B--z.qB;

p1=z.p+(6,9){1,.4}..tension 1.8..{1,-.4}z.q+(-6,9);
drawarrow p1;

dOt z.o, z.p, z.A, z.oo, z.C, z.ooo, z.B, z.oooo, z.pA, z.z, z.qB, z.q;

label.top (btex $p$ etex,  z.p);
label.top (btex $p_A$ etex,  z.pA);
label.top (btex $z$ etex,  z.z);
label.top (btex $q_B$ etex,  z.qB);
label.top (btex $q$ etex,  z.q);
label.top (btex $s$ etex,  point .5 of p1);

label.bot (btex $o$ etex,  z.o);
label.bot (btex $o$ etex,  z.oo);
label.bot (btex $o$ etex,  z.ooo);
label.bot (btex $o$ etex,  z.oooo);
label.bot (btex $A$ etex,  z.A);
label.bot (btex $C_s$ etex,  z.C);
label.bot (btex $B$ etex,  z.B);

endfig;



end
