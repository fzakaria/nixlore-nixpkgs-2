From: "TredwellGit" <tredwell@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.33-50 -> 2.33-55
Date: Mon, 13 Sep 2021 01:11:47 +0000
Message-ID: <137597.patch.7c30fc6cd2b9@nixpkgs.nixlore.dev>
In-Reply-To: <137597@nixpkgs.nixlore.dev>
References: <137597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137597/commits/7c30fc6cd2b9ed936220a3ffe32240bfbd5c86da
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/glibc/2.33-master.patch.gz      | Bin 59430 -> 62804 bytes
 pkgs/development/libraries/glibc/common.nix   |   4 ++--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.33-master.patch.gz b/pkgs/development/libraries/glibc/2.33-master.patch.gz
index 4a287d5c9ca148a2e852930b3437e94bbd7751dc..a5f8154dd823b5bb102939c3af48b6b9c0522140 100644
GIT binary patch
delta 3927
zcmZ2>f%(cS<_)UP>es}27vC}v*!MiV;)N<t!h}Ce%Svvg&Eh%BtTuDW@gCjVF2?KT
z9(-{BeynXz@4=@JxDRerS#$N(?byn%ox6j-f6xy;5&o0+$ETGxJU=4-nzAR|6Zx9D
z@{DoPMb4QO!R-DWTa!4B<ZAOgNRm3LQ{;4h<1)F$)7M=xpSPiO>pz#5^`CsSY+Acq
zw&l-i@u}$-y!}ZpdaM1_tlzKxu9Qj=oqtKuahB^3Z`QMqCcX^&#`fx?Kw;Gqp^LA-
zG3Mnf`EF@$Tc92kzVtSOa_pxBj{>c9XW_*Ri;7yaM5i=Ku6f~T?Yzv9d1lFP*@KrB
zct=Q;aCtYEMO<on!80|b`0j&AIj`&YpIDOgV-l->+P}q8%M00x{-*qJom02mXxsM(
zJ9n8KIn-+L<SPHfqFJ4H8x}lF-g7|GblQ2_X^Wg~<!c)yKW(VmCA?}^M8?{wXAiOL
zm~P9ucy2+PUS~kbn++i)6E`WiGqJ7HyP0j-_v>m{x7+K5@22O3Wxdj>|MpjQUR=)l
zn~&?WIN2^uJ+WinB)&y2rrUSsZ{d18`(0S&VuMrb7708tD=GBvz8<nSN}_ebmIWfK
z?;Y8=H{eFV7In`}S!<X7d34chr;BQ3!Sb5wmlj5~t2(Qe8}z-M#C%O>eqK25k;xBb
zf9)|}ef(?x^Y~+>dv_mx{O|i!&YpDbMuzs|LRWJVpKI4It*Ow_h~)fvXG^|K^1A14
z8=Z5Wx$yBO=`-cu<ewpWBuDH##|)2tHqrYMI)#T6xqiJ({`2u_`1Sio#k*%^Zn55R
zxZYuITtVc)1!9w`FF)J2;`!6lXJ6#z?eVIcpUb%8$FB|N_?P|ld)m)^UFif1=V#^g
z+dBRKijwE5{xfsi5Ls_@F5%7lr<)8#eo6kEtx`4l{e-d^H#h#g!5jLl+2Vtxsl~I`
z3A6V82>jf`z2T{)_OTy19|Zd*hPdXKO1+(Yeos<K^yy5tMF)C0Rqcv>F3<N_=668B
z$};!c?c1xR|9soD;?p{XiK6ohB-Ll`pDq35l*geQc@={Mk+0vwbj8m0&a0pQ`O9MS
z{ZcQPSeSorT9efn7PaBZn@ybWc1itVW?=aLf6Cm0T!$5S+TPo_zF(TK>gv}_uG<R?
zj>$wHkE`#r>bb;g`&4M3eSJ`-zM0~c&bfX4z1b_5EIlg6uxQ%B$vi1KN4!kG=M=M9
zH#~iF&-~W9lb*>+nt{=$Hd#Kpu(UT#to~~PpY{UH4}2NZtVB2cFmhTs@8|E!$rFzK
z?-zdj=Wgiiw!<sLXGXuAQS(IFaKo=^KCQs@)o=2qPpYw8(6j#z`>C`x^|0RyAH?2`
zlK5vC<HOo{@*(rhto+(7YL|nK7N2J<DTqq@#R&4ro!IF7+h!tl=ht6|o3^Gn#%qzv
zsl)Yp2Za_$Ms4@FTz1$%Vv2@Z9E<gbrJ06b_P>wuh!wiN*_h{Wo7hIxxDpTfiS19y
z_icVD+mz~U)1l;aL*+;6cK7w`One0Hs;j*f{`{=-mBNpl^TndlTXzRf&w6!g+lra1
zvy0<%rsTBWlG<yLH+zG#^z6v>0*M-vRr+;!_HNVYu2-7A({rlEL7f#mXPN`&s4koN
zwQklc{@0Noy50JB+<%$$Lr|}7!`I`hf2uWQ%=wz2E8hR8Kt<X9wWj^+y%zOft6COL
zxW1k7{gZ{9KiXxlH2cdJ%-%BhpOyK+NwMNngimii+xuDKMnbyy<H^tGNnXwWIHU5x
zsf~BtT`LWl+&(E()SK;Bo|gV%(ymMIXIfo2xq05&XW1owg-_1EPAxE1mEYndJ^gtj
zd*pUU-xnra2Og+Ch~1;=8ko^MFQ=*U&9&$J8|3<L?75vPtmx}HBW&rV(9~WL(U_S&
z9*Lh!rg}|_)Zz|&`t)4De$6{uzP!$1|6TgI^8PvlPG{k6B{{yOZU@)YyRuyKE7%`b
zThI98^;6YTds-wuPhxc6Ij=zJ#@r1lhlS@b{@fE~oN;ca!B0-P`IX&Ljs<!Xb&H#-
z*v%)fE7lxYbM$oAJTLzlAFn4pW3+wft<$t^b9#Op%l&=_H6hNQN%xv{{fz?stW;H|
zB`-ShNcOqj^N)J2vDfVQH+HY6DXcI1`7Ft%vij2>-iSxXW$o@ybN_i+?o{CW6*8sq
zmLX!dlyrkl^o27&$Gp%Gtk!Vf+g^0#_LRkS3uI!oES|alZojf5&9qP^=YO&5%|QQO
zS(Btixgt83EKt+hdTC1GimP&2o7$)41W&5>cmMZW>(SYn0k=GsMovuW-0CHjyjY{R
zUMST?EjYF{tn<`?EniQ#+H9J=z*3mqsYl6_>*=uy@g0Iq&kpA7Tyi$;hmG3xCCN&!
ztnwJGT&7+<GBIoU{qhWr7u6@<81J7a+HuNh^73QO<@-OjMrS-<f6rUPWdG5{MRr>Y
z^4=$G;%EKC&E9kEu3DsUPlaVl&Fv{`6`yfFZr)g*d~Ex!wGZ8#+OJ<aI_U#v@#{%#
zFJ3&^7A75N7E)qW=Nl8*aaZp~Y)kClE&U&^t-tq@$%J{=<~{H1o=u1{;o_MQvA^zP
zTFs|#PyYPez9wtGV9NUsaxZ3?J&>$;cjC`UW_t^jRd<{>{d-Ye<<WEX^3h3$Ds&2G
zZ#!*s;rCTGJ&w8cpQ{R`zdWArAHUDSQvSD^WmT<BRf<u>dr_14iZ;fw`;tm=Epg)F
zN0v;yxihO#!GCq=&ndIcC%(V2{%Km*5&k%t_6_@E_4A&~%xit6tiMC<tMz^TKi`bl
z`J*p+{@h!){IA;!1GVlCmjY~MJ7@SDwb!ypKO!CXV4;<2#e4?7w)(VpmM;u$39gFr
z53jki+wnv0MVARj+&Ou}R(W04>B?Pr%A_xMj@YpyL92Dn3VmhRw&(3!Nxf&EMNL1=
z)3RH3WnIS2B?76dQfEAuzPPEsvWR<ys=?ao)*0S+`!}kc@`>;iKGr&Ir%saWw4IvH
znww6zEIPAErO#LF|5-yb7H?ho`lBE0D-BKv%{|+(W%KK2Zc^^GY{{%eV)rEFa~#v|
zCU8&B?T~G8Px^3LGI5>9RFlS4vog42CU)2SlWpod5k0B>NLJ*b$I(kx&7A)FSZ&YF
zxuttszN#D6UXic0>n}@D6IUuNbCfD+OyH0ck=B~<(DvrZ+v~)ithiny@ikKA`{er0
zD`BmSy60Vr9@GfDV3|}I)^<>HO~A#M8QWPCdOl{a4YA@*mgW>aB%j#hv1DW6R9CKR
z_0oP5XSS@EvF?P$qG#q;T=wps$LGDmq9-&e?Qo)$tJF`K?hN6(f%{9Qe_ApB(2|>$
zZhXI`?B_l;-B;5Va!~5#yu3ZUY~EIvw;xm!u20z#@8j*W=j!U$2OTd6@$KeVWv88e
zcFCT7oPB@xvdytPDD}bnxscH7tY`dF)H;%Ce)8G9zsCK;d!6q)bvvu3-P{s?)GWOG
z)LgcTZoPQ3Ds_LQ!p);MU;aFLvw!-XH*P_({$D4poWZ=DVgBS_s~f8|J#N{$-dX+6
z_BO*_+nvph^~-o8_ryQ{&k3p_*2d=M-!>EYH|G!6+4x;*^Ry=|io2E9@Lc>zL$dU=
z-MnwPdN(b((ePGc;_bE0-|m+mzr1?wvUg$P8nT~#Rs8p~KlwP%YhTvP^Ru7)aB1mZ
zB7TqOT|-pigoPpw%b)5-PBQV#U;N-&N|+J5Caa;vvNFGE+B52-y(ZSy8U5*Cn)u^^
zW9=gEdzSb6*_7%hB)>^tpJ8<}_~+v7%tZ-bIP(`SI+vmRl7Ua}SmuKMY8lBn7Y?-M
z8EVavI{a1k7R#F?5suIgTvyqQW-p#E)LK>i;;lvWwSV!czj!9stdD0oC|xhGV5+@b
z()rATi;UJkI)9;adYS9I!1^gq{;m6D{Abd?(CX=H1GuUu?L1VtH23zzh^8|)P92q9
z>!CQcAj5j%;zy|qz5X&Yq;6T$ahP|K#M1V&vuX^>u08x#^1hU-c<K@E&NEdf&j{PT
z;y!<*_RxtLU)>JA%~)l)&R$BweE+vyS0^8z|8aw0A*ZWEeHQC3>j~y-WB!J|39m0<
zzFf2M!I5>TTu+jVVzmXA3E#Tox!@q*W|^0Ug06R(>m}#qFa34!!=feY^bfG}eoALK
zY9qnV`{-fDRMP^^2tKiDrEf86Nn6rcYE!%~RPi;3E;zd5c}RAJqwAiQ#Fp03U2evY
z_i`nETqarh-mc--(yS=a&n6+yJ#0gou13wS=RG;2Ye@oExx1~f78~OxC4MmzorwmT
zEfZ5)^%j2mRlG!dN$Rb@#l~$NTU`A(HNBEkO76-mUK&xRpR)P`#}1W-tWc}9t#_yX
zz0g!%!0}=B8m()t&Y@gU>w2f>pPVYWQ}Dur-BHrJo-g^Wv!&2)gX`kMpBtPHC0}m)
z*x}<{d9vQfBsX}6T6oway<~Syhe@59seg9PO}-m`@fo{G#)b5sSLe>Vd}7X~>6T$U
zd-YP5A70{f#^BSQ9hLRV7f$%K&d-^t_C)sfnFi}L8J_f9Zu=OUCuKU@zdA!v@C*Ci
zjr)Y>x~BB-UC5SA@jGycc|r?==fofu@mq5}Chj$Vrz9N6S?}p*y!Y{&zt->nKK*(<
zRmdv1G3~+2ix=bn9@OuZ=Vsd;HfPmbhvU=gSGPaq+P{Q7VBwF{*;+hi7p?9-o?fx{
zZjyxR7xgu7ODh=Ga9Dm83V*%(>fL{iyAADMG}--g{qHXF;{Ll!Z}|Nd>KVE6r|oLv
zZINs`<S{p6`|Z_XY`w4S>z#JQuiO5*I+mkq!NR{wyv(OGdnBjY*h%#su3C0v-MmRl
zWvo7&h~^63we0rGBVjs8jH`nxmmOKRPh}&Ero}{IBVLUKD`!q$vA~|MtL$!!!JC#l
zJ8FcNet)9=O8rZJ$XTb)-ub`MHW^s#-t#YKj@_cQp=R&&+AjZG>#wOdW9Dt6`i%Ko
z&4l8!uP>3`W??mT=309h{STj-KK|Nz@XoiuH~Ra}{!O?h|3Rs<d`^nd%+k*he&qsE
zTYTp=$f`S-&U7!*_&q=T>bAf`7j@%oUO1iJzy3+h?YZCcdX8r$KK^%NzU2P-+pn)}
z4_TkH<<SbxtKyfR_3hkaAha#pHF0_Jp(0<6dV$R!_QbxwY&8GgFFRlVJ&Cgl`h=HS
ze!JVPEwOO5^1Ge7dR^O3Xa-;0+F`W)#o_&%ovJTrCl~cENdI_$s-f5?-KmDtzUNLc
zoc3kvDTz%l=FJI7<ci~Ez0h`KQTWpT%&xy1{v}z-OB~MY*W2Ic{_oHMLFc1=ab~ZQ
z)=C?H*eyKKceblhP_y2pK+lWQwt7DOvGlC{oo75PYc*qk{yOAd)V(_|+3GK!IDcZ)
qx{^0VzcMT4u1vaIJmX0(=f|yjc4D7(5~HU7XX@T%?DDUMnE?Rk__dM%

delta 527
zcmcceih0=u<_)UP>et5J&TDcI_$!(eZ=$dxrp4~UlFVDnGFSW7AGpCPE#y2q;^)6}
zspV6<PcZv;onCil=FQF96PHD(oxbd^_i*(y-ijY7lNim<#vgaE*|JdX*{K?Brg}xO
zLZQUA8wu>(9}Q0Id!Tf(+^Bz(1=pmAU(V$(qy2B}j=o>G{iJ7W<O-L1xxCo$j-zJN
zlz1K`?*10L_S^e=<yRNP*4!^=X^U*}pMOZltS!&<p2J=x=XvwA-M{?$!Ep5cPQES8
z%m-Uy!Ygkv%rYx9m@&sEKciSA;ELnMTaw<6{9z9r-ILXJANASwcVfm#xyjSs1ZJLm
zw_KI?NXD8YXL}EO-?<i=7L;8f%v#@X`~PCk>AU<7erbQ?PTe0YciVl&PCe%c?(iv3
zN@pjY$n?x-ZfdQrXtX```1v;pt1X{@@_w1H{p+ilKBm4~uNG~-z!(=9B(ddt>k&;(
zNh_{1ZGL*(Yd8a9WN&J|4wTRR8nGqp>lv5LL9yXy)6JzTs;c%r>)5TjV}f0@<n`D~
z^^9FJe|p<oT(!npcbeu39c8Vi1M3$C&uqIM8niUb)g#zr<7cNUZyh!~yvE6Xa@E#2
zvF5FzVrRVO?3nDYzqsS>@>^@JA1(ZpU;k*<^sAS59j(~2=dk7b!@vGM{`dLftZPS0
rXMH*!!gj2CDucuF&J}%PWjli+EqoX35IR=;n_X7Ti#73P2r~l!w>1g-

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index a715ba752ec1..3f78ef4041a6 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -42,7 +42,7 @@
 
 let
   version = "2.33";
-  patchSuffix = "-50";
+  patchSuffix = "-55";
   sha256 = "sha256-LiVWAA4QXb1X8Layoy/yzxc73k8Nhd/8z9i35RoGd/8=";
 in
 
@@ -61,7 +61,7 @@ stdenv.mkDerivation ({
     [
       /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
           $ git fetch --all -p && git checkout origin/release/2.33/master && git describe
-          glibc-2.33-50-gc6cadbf83a
+          glibc-2.33-55-g4b95183785
           $ git show --minimal --reverse glibc-2.33.. | gzip -9n --rsyncable - > 2.33-master.patch.gz
 
          To compare the archive contents zdiff can be used.
