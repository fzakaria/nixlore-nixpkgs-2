From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] melpa-packages: updated 2023-06-11 (from overlay)
Date: Wed, 14 Jun 2023 03:23:14 +0000
Message-ID: <237676.patch.9c98366cdd45@nixpkgs.nixlore.dev>
In-Reply-To: <237676@nixpkgs.nixlore.dev>
References: <237676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237676/commits/9c98366cdd456f1bd3de90a9bcd67bd1d82f69cd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 132b896b7df38382f480ad2a72618599621ba5fe)
---
 .../elisp-packages/recipes-archive-melpa.json | 198 +++++++++---------
 1 file changed, 99 insertions(+), 99 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 4c72811bf06b..bb15e56ed942 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -7111,11 +7111,11 @@
   "repo": "technomancy/better-defaults",
   "unstable": {
    "version": [
-    20230512,
-    1614
+    20230611,
+    432
    ],
-   "commit": "99e96ba100ab8d5424f36f9087ca26c2e8a981bd",
-   "sha256": "058rg6znpw3nqirpnmlcdmrjz903ni84hj19mknrqs21szg1hlr7"
+   "commit": "7d0e56b3a7f84bea6ee2dd9fda09da9df335f89e",
+   "sha256": "17gbbf6m548wiw6ra40vf2q0nl7sxrfia29ssx3ikn7j59q6cc7g"
   }
  },
  {
@@ -13797,11 +13797,11 @@
   "url": "https://gitlab.kitware.com/cmake/cmake.git",
   "unstable": {
    "version": [
-    20230608,
-    1510
+    20230422,
+    828
    ],
-   "commit": "5b39465ff1eaf8fa5be072cb6a52f53aa1e599a8",
-   "sha256": "011dnd6cjjccqgszbx989fk23zklm5da95402xgbl6rvi0y7ivxy"
+   "commit": "a2fc16510ce3f89e34bd802c808d10951cfc94f5",
+   "sha256": "0z3vlr56jmiwzlr5qjxmvcn8090jsj6x31xnv11fk6w7dqc4lrby"
   },
   "stable": {
    "version": [
@@ -17069,14 +17069,14 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20230606,
-    1010
+    20230609,
+    1654
    ],
    "deps": [
     "compat"
    ],
-   "commit": "c0f792740a0aca38c64eea711ab395a11f38f0d1",
-   "sha256": "0j9nhas861vhyyw5mbmslb1qxc6f19adn519ab3kmky30w268cmw"
+   "commit": "4e7f8c6e1840dbacdaa25c67d23a6bbd451ba2c5",
+   "sha256": "0ssjdi8axz27zznc40b1y13w6zbmhp5yiz9bqrw84fg4gidkfxv9"
   },
   "stable": {
    "version": [
@@ -27862,11 +27862,11 @@
   "repo": "casouri/eldoc-box",
   "unstable": {
    "version": [
-    20230526,
-    2100
+    20230610,
+    700
    ],
-   "commit": "e58ecc46996a9c0271e2c3e68c921b6c7cb10026",
-   "sha256": "03jlri805qnmsns04hbdwn431dn98jb5nld3kbagfbdk1c2pigib"
+   "commit": "049eacfd9808c446d93891b4d3332f5d62c0c053",
+   "sha256": "0phyg0b18cxhjq8wh1xkm1c59vfv9rps8r1maalsvjr2v83n6pcv"
   },
   "stable": {
    "version": [
@@ -33565,14 +33565,14 @@
   "repo": "linktohack/evil-commentary",
   "unstable": {
    "version": [
-    20210210,
-    1702
+    20230610,
+    1006
    ],
    "deps": [
     "evil"
    ],
-   "commit": "ca182e27156198db533bf6d48b7e5f6f54081397",
-   "sha256": "1l8zi9wlg1f7ffm8gh92qwk3q7h6cdl8b8zkd9hcda53mq6klpjr"
+   "commit": "c5945f28ce47644c828aac1f5f6ec335478d17fb",
+   "sha256": "11bj70kixsar41mw4as14wadhbg8q09dxi37n39cnw0xdli0fj9c"
   },
   "stable": {
    "version": [
@@ -50803,15 +50803,15 @@
   "repo": "emacs-helm/helm",
   "unstable": {
    "version": [
-    20230606,
-    1113
+    20230610,
+    741
    ],
    "deps": [
     "helm-core",
     "popup"
    ],
-   "commit": "eeab712b274362924520b110d46c826f22300947",
-   "sha256": "1zbhm60qgh9lzw81q13szzc0d6h4844y1lc7xljbjb35428mj7p6"
+   "commit": "c04b867ab5d0bb6d0ad52e52c7a5319e25da6358",
+   "sha256": "0v6paisxmw9312jkq5nj4brc4snfynwvhdgj453n1y0pmccnvrmv"
   },
   "stable": {
    "version": [
@@ -59506,11 +59506,11 @@
   "repo": "J3RN/inf-elixir",
   "unstable": {
    "version": [
-    20221120,
-    2028
+    20230611,
+    324
    ],
-   "commit": "6fbb0867b586ad1bf8adc09cc55f33dfa72db833",
-   "sha256": "0gwg2hjz0s6gkyifvni3mghrp7174prwrl46sbxx5pi9s435djpm"
+   "commit": "d4ace5ac49c2bb07818fd2f40bae1f1a25e95481",
+   "sha256": "1y0g0zqyccd7w2289m67g8icgy5n9gh2n0rmdhc0z85w4ybr9748"
   },
   "stable": {
    "version": [
@@ -59951,11 +59951,11 @@
   "repo": "ideasman42/emacs-theme-inkpot",
   "unstable": {
    "version": [
-    20230511,
-    116
+    20230611,
+    243
    ],
-   "commit": "43c008f05b982fa41fc477b2f487ce04023dd073",
-   "sha256": "12si69yrp0r34i1fswcfv94y3i2qykcxwpw086lcsylfrx88ydf2"
+   "commit": "7eb83235047b3b126e07023b0a897be62f362c74",
+   "sha256": "051spjm3hpl97ba5xpmdwz9kpqw2747w79mk5bwi2wjfy7p2skc4"
   }
  },
  {
@@ -63948,16 +63948,16 @@
   "repo": "psibi/justl.el",
   "unstable": {
    "version": [
-    20221222,
-    1650
+    20230611,
+    659
    ],
    "deps": [
     "f",
     "s",
     "transient"
    ],
-   "commit": "141daaa4b0dc07fe25423609dcd14441a9f2613e",
-   "sha256": "01z86a5bfpgsczy4xbzl6wwg5wwcjnjb7za7xsdv8lvam1s4868n"
+   "commit": "30ab3e8833a2723e0331bcebdbc79a4a4369be11",
+   "sha256": "1sbrhr7z4cb7lka15i0qw0c4x786xjzjgix9dzghvi4q16kmkhjp"
   },
   "stable": {
    "version": [
@@ -67077,11 +67077,11 @@
   "repo": "drghirlanda/lesim-mode",
   "unstable": {
    "version": [
-    20230608,
-    1344
+    20230609,
+    2202
    ],
-   "commit": "9fd94af69ee08b4969d721f9aa227e7d85153ee1",
-   "sha256": "14ggdnd1dsd87y021y2hnfbcfg617m423x0n89j9igkrwnc31pw6"
+   "commit": "2e3be0e7b00996ac52e9f3b4b5b08f319b3ef6dd",
+   "sha256": "1i2bssqmjbk0m1wlgpzws0rmdaygxayhx8fcbndkys7m0qfzhykn"
   }
  },
  {
@@ -70615,11 +70615,11 @@
   "repo": "roadrunner1776/magik",
   "unstable": {
    "version": [
-    20230507,
-    1716
+    20230610,
+    808
    ],
-   "commit": "214c335aeac7e6f424b6c12fa1372b185f113d2e",
-   "sha256": "11szi9ljgkigbzp1c4wbbwx66nbnsjv6kvcxhhiq7rziv3vvbnk0"
+   "commit": "d1a117bef989e039fbb72ac542133c73cdc70758",
+   "sha256": "1w4qm1pf9wcbsikjgwvc074d1yil55vhr65n38rqf0v1hdknj00g"
   },
   "stable": {
    "version": [
@@ -74855,11 +74855,11 @@
   "repo": "protesilaos/modus-themes",
   "unstable": {
    "version": [
-    20230602,
-    418
+    20230610,
+    243
    ],
-   "commit": "0f3e96982cb2b9e78df0ee8c96f7a0de211e37e9",
-   "sha256": "1apg4pb2jp8whr8gp4190n08ny36vyxmhp3h3d5s37kdygpq5k7h"
+   "commit": "4ef638c53b1eb35e8861da6bae47dca4584d2941",
+   "sha256": "1y71fxyg3lb19csigw0l0yyfliyciwvk2pjbs2bh74sbh112wwxd"
   },
   "stable": {
    "version": [
@@ -82724,8 +82724,8 @@
   "repo": "tyler-dodge/org-assistant",
   "unstable": {
    "version": [
-    20230525,
-    456
+    20230611,
+    544
    ],
    "deps": [
     "dash",
@@ -82734,8 +82734,8 @@
     "s",
     "uuidgen"
    ],
-   "commit": "c572c1a2f63fc8e05b8ff8ef4bc8956ff89edff9",
-   "sha256": "0c4357a6q81z5qnmvxwsrs9hmk36ikkg4h2izchw3a17ck5wmab4"
+   "commit": "85977c9894437d0a3e6ed4afb2baa1534e1ddc22",
+   "sha256": "14yi94x4zdgk5g69m6czpagkh8j2dff21vxgirxknr297rncypjz"
   },
   "stable": {
    "version": [
@@ -86553,15 +86553,15 @@
   "url": "https://repo.or.cz/org-tag-beautify.git",
   "unstable": {
    "version": [
-    20230602,
-    856
+    20230610,
+    1559
    ],
    "deps": [
     "nerd-icons",
     "org-pretty-tags"
    ],
-   "commit": "972c1efa7eb3c7421b4feb63a3dffa7d3a6d6b3b",
-   "sha256": "0qiw3zh9pyvzkv6c15wynljlm975dxwhp2zys361r7nlg9fzsg52"
+   "commit": "569d2fe6548bebd4171c8410cdb104c0321918be",
+   "sha256": "0j3ypzqyxma0yl1w9y1qsx7pl2yzgvv4xsrj6bpdz76k85f5ixg7"
   }
  },
  {
@@ -89610,11 +89610,11 @@
   "repo": "melpa/package-build",
   "unstable": {
    "version": [
-    20230609,
-    1611
+    20230610,
+    2138
    ],
-   "commit": "1f396752ca35c4970318305b8bfeba2dc873edd3",
-   "sha256": "0hgwg59lrja403q9jz82w7s6jy9rb44p4sirn5d2knns0ipymjgl"
+   "commit": "a14752cb5993e4931996a14f94179364645fc500",
+   "sha256": "1hyhmvjwpy28mh499kbc1sbqkvc59a7qqyzmlnrc9mdwy9ji2wac"
   },
   "stable": {
    "version": [
@@ -91257,15 +91257,15 @@
   "repo": "vedang/pdf-tools",
   "unstable": {
    "version": [
-    20230404,
-    327
+    20230611,
+    239
    ],
    "deps": [
     "let-alist",
     "tablist"
    ],
-   "commit": "7ff6293a25baaae65651b3e1c54b61208279a7ef",
-   "sha256": "0cc80k7xfy4j636afzfl8bljqzdwspy328q6ds2qvsfz82paca2p"
+   "commit": "c69e7656a4678fe25afbd29f3503dd19ee7f9896",
+   "sha256": "02l1mwil0r8zgg3377i6zy8cz6kl48hncgyl8x6aigxrrqzsxvza"
   },
   "stable": {
    "version": [
@@ -102814,16 +102814,16 @@
   "repo": "sagemath/sage-shell-mode",
   "unstable": {
    "version": [
-    20221020,
-    1012
+    20230609,
+    1725
    ],
    "deps": [
     "cl-lib",
     "deferred",
     "let-alist"
    ],
-   "commit": "80fbb4ee9ed8507d22214ed7a4ffd135c9e8c7c8",
-   "sha256": "02wzr52bw63av2pjc2bb2szznjw4073d2ysh63074llvz2g3jvcz"
+   "commit": "c3ea00d8ba8e4dac326066793b4ee4f97a7cdcb9",
+   "sha256": "1hjpdfh60vi521llhd43pgq1c2k17xnfn2907k338d9sh8pk9gjj"
   },
   "stable": {
    "version": [
@@ -106530,15 +106530,15 @@
   "repo": "slime/slime",
   "unstable": {
    "version": [
-    20230605,
-    1004
+    20230610,
+    829
    ],
    "deps": [
     "cl-lib",
     "macrostep"
    ],
-   "commit": "96de8b0baae985ff7589dd11c83db066d50bc566",
-   "sha256": "0nrpy6c2kys3b7f7cd7v9s7asjlhyh035my4yjl90ky9fzsmircx"
+   "commit": "50d4a7b16893612b61715c3818717c4d1afd67db",
+   "sha256": "1qn7shpklb6pyfgfqwwdas7gmbdz5v4mbhcn4yaq5g1ljvyp8g7x"
   },
   "stable": {
    "version": [
@@ -108792,11 +108792,11 @@
   "repo": "condy0919/spdx.el",
   "unstable": {
    "version": [
-    20230609,
-    123
+    20230610,
+    116
    ],
-   "commit": "225fbe14e21fecc231723006b6a6f44ddcbada3d",
-   "sha256": "171n353ksih8i7xxflmzlr0l7dqbzp0zjjwq1j00lc6p5p080l25"
+   "commit": "12ddafcb939594fb3c6542fc62c2a7da15071055",
+   "sha256": "098xsfyp4mgmf6ng8cwwp4gmbl4glg171b7k73dpf2ixvkrxccxj"
   }
  },
  {
@@ -110680,16 +110680,16 @@
   "repo": "kiyoka/Sumibi",
   "unstable": {
    "version": [
-    20230531,
-    1247
+    20230610,
+    739
    ],
    "deps": [
     "deferred",
     "popup",
     "unicode-escape"
    ],
-   "commit": "e23cef243d4b635a5e24e0b8684c256edf3d73c9",
-   "sha256": "0ar88ylhvx0j6h5q8r2clk5r9vm9w4va8nnz33xsrmqrlgwssjvi"
+   "commit": "2705b96eec49e742f661651cebfc7b4c3e6c5416",
+   "sha256": "1ix1i5qwbqv3cazljyyrm2pmi113z0njzxyj8s4vqqbif5l0m6x8"
   },
   "stable": {
    "version": [
@@ -113779,11 +113779,11 @@
   "repo": "facebook/fbthrift",
   "unstable": {
    "version": [
-    20230520,
-    1703
+    20230608,
+    616
    ],
-   "commit": "5f8415018bf7f1a5396b8492c5dd11a447aac303",
-   "sha256": "0wnbliir1487mf0pq6m98170gws695miw087xq2d0xavfkdyb84l"
+   "commit": "9adf90f43fba510bf6a40f3fac24904202305020",
+   "sha256": "1xmck4c2aiygnm1v4snb21nlv7d0419zmnjiaaimk3c25xwcbgvj"
   },
   "stable": {
    "version": [
@@ -116707,14 +116707,14 @@
   "repo": "Ziqi-Yang/typst-mode.el",
   "unstable": {
    "version": [
-    20230425,
-    337
+    20230610,
+    1237
    ],
    "deps": [
     "polymode"
    ],
-   "commit": "5ce6669a28e57ea6f1009c85543d28686212cf32",
-   "sha256": "0v8a6hj5psg87j90lskz1z8k6yqip7pn893673q475a2lga008yd"
+   "commit": "846317529628ef5881e39a47080cb91e971b43b8",
+   "sha256": "0izh7h3fgaiq9ff7g3rylhhaq3wzqzsfb1srq1m6yhqcnm31ksbb"
   }
  },
  {
@@ -118858,8 +118858,8 @@
   "repo": "gmlarumbe/verilog-ext",
   "unstable": {
    "version": [
-    20230608,
-    1827
+    20230609,
+    1745
    ],
    "deps": [
     "ag",
@@ -118875,8 +118875,8 @@
     "verilog-mode",
     "yasnippet"
    ],
-   "commit": "a2b24b7c949f792e9d418a94ee0936117dd2788b",
-   "sha256": "15m0q172imhh0kkjaas3sy5mpf7iqpx4l4la2ni88jqf9v955r6n"
+   "commit": "bc04321c22d95c76132f758f12b6fbec9c376189",
+   "sha256": "1xc1wff3wamh3pa18zybd0szfaaj6hvs0l00xl7jn4r46d6yhikh"
   },
   "stable": {
    "version": [
@@ -119064,7 +119064,7 @@
   "unstable": {
    "version": [
     20230609,
-    1245
+    2131
    ],
    "deps": [
     "ag",
@@ -119075,8 +119075,8 @@
     "lsp-mode",
     "ripgrep"
    ],
-   "commit": "a9174cac40c0843259231ea0022f4e579f9f08a6",
-   "sha256": "0za03cnwi2lwlm4bwhi187k2d416fb6szbcalhhg9drdywvz2ggl"
+   "commit": "231cb1a7dd582625035b8768e37f5bb9d25ff1b0",
+   "sha256": "1idf6cq42zf9slkhha1218hrz93jddp4f325lq76z283af34fpwl"
   },
   "stable": {
    "version": [
@@ -119753,14 +119753,14 @@
   "repo": "jixiuf/vterm-toggle",
   "unstable": {
    "version": [
-    20220820,
-    1608
+    20230610,
+    139
    ],
    "deps": [
     "vterm"
    ],
-   "commit": "b94522e3a4ddaae098f4711aadce675e891cdec8",
-   "sha256": "1glzc23mvfn84h3v8pqpncm67xljxvpn04qkjrzpw982lwgi6bjz"
+   "commit": "b189a2bb068123c962ed0d917409e5afa68715f5",
+   "sha256": "0jj8lms9alyi6w302kd7lb94p10sip4h9dvpfm72wmj5mn6yvrx7"
   }
  },
  {
