From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] melpa-packages: updated 2023-03-07
Date: Tue, 07 Mar 2023 21:42:24 +0000
Message-ID: <220059.patch.fa7e1ed7dc95@nixpkgs.nixlore.dev>
In-Reply-To: <220059@nixpkgs.nixlore.dev>
References: <220059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220059/commits/fa7e1ed7dc95e2ae4ea82f0e9df3d61f0b9384d7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/recipes-archive-melpa.json | 100 +++++++++---------
 1 file changed, 50 insertions(+), 50 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 706d03aafd5d..d0f8df9fa162 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -16728,14 +16728,14 @@
   "repo": "minad/consult",
   "unstable": {
    "version": [
-    20230305,
-    729
+    20230307,
+    1455
    ],
    "deps": [
     "compat"
    ],
-   "commit": "20c65446f3631636260ac319b7744af55e3377a1",
-   "sha256": "12q1m13k0vhwvwnmdwfcv14xmnl8qc187j7k2l6vxyimgxxr9jxf"
+   "commit": "e408ccfa41f542c1f55db1f15972291f1c79a557",
+   "sha256": "0mv4ahvrbicjw2icqq6gyrcpnk85gdk7zb2i7bm5s4jm067wll6c"
   },
   "stable": {
    "version": [
@@ -19723,10 +19723,10 @@
    "version": [
     0,
     1,
-    1
+    2
    ],
-   "commit": "ec3faea2deff52c2265e41a8a0674bffe2b7ab46",
-   "sha256": "0b551lji4mky1jgczg7mq8g12yy1d1r400p7m5nz4z8kwq7g0mhb"
+   "commit": "cbe7b16141bd80fe4344f0403e61fd7ee4e0fd89",
+   "sha256": "1mdiafxbfz31blp7c86m6sp0dmn4yhnbs2mhzh75mczsg0gzqc4v"
   }
  },
  {
@@ -28266,15 +28266,15 @@
   "repo": "Wilfred/elisp-refs",
   "unstable": {
    "version": [
-    20230306,
-    1618
+    20230307,
+    1656
    ],
    "deps": [
     "dash",
     "s"
    ],
-   "commit": "c7bbe44bdffb50de98cb322c4451c2fdb176eb48",
-   "sha256": "1ar906p2n7kya68fq502r89hq49xdrhb80c1ysqklig0bzw8z4j0"
+   "commit": "afc82c235feb228dbc860587e607599f5e67aa20",
+   "sha256": "1670jj0pya74gb0xbjlfmka4w06hzh6ya1ai9f4brxp4n9knc13i"
   },
   "stable": {
    "version": [
@@ -28890,8 +28890,8 @@
   "repo": "emacs-elsa/Elsa",
   "unstable": {
    "version": [
-    20230305,
-    1645
+    20230306,
+    2246
    ],
    "deps": [
     "cl-lib",
@@ -28900,8 +28900,8 @@
     "lsp-mode",
     "trinary"
    ],
-   "commit": "1fb0f698d9305bcfb501aca1ae9476979ed67117",
-   "sha256": "1lg6ins21h2d1g6jg3yir4qkk2cicn21ilcyjpxi93a2xb648ayj"
+   "commit": "71e8b3f2e79878b2df9990ecabd7eb3b740f23b4",
+   "sha256": "044cmzx8xbhrgf2xsm9341sz4sk5cl6xpgdmyai1gpwfwmdn67hm"
   }
  },
  {
@@ -34507,15 +34507,15 @@
   "repo": "meain/evil-textobj-tree-sitter",
   "unstable": {
    "version": [
-    20230219,
-    400
+    20230307,
+    1120
    ],
    "deps": [
     "evil",
     "tree-sitter"
    ],
-   "commit": "02f8253034042d8f171bc0ef93e3538b71a29153",
-   "sha256": "0r2wfs1762jnh1svypyzgc00f8la4vjlaxz1bifbds11ac6g4726"
+   "commit": "30cd60a279945aa6dbd63bb9a698668fada4c9cb",
+   "sha256": "1chq8g1s8hsx9m97nfp1qhpwi6hmbhpqb9zdkpwp41izzzkxfh4x"
   }
  },
  {
@@ -48068,10 +48068,10 @@
    "version": [
     1,
     0,
-    0
+    1
    ],
-   "commit": "fde04c9905de2a7ded5a1590e8296fee801d313a",
-   "sha256": "1jb8v4fdx5kaf6jckzpfckpmkb6isl3jj8lcijh1wxcjwj7wdyjj"
+   "commit": "a8de3ae18fc0fcec220a236165a81dfdc042d79a",
+   "sha256": "0drg83jnsly60mms9l0jl50wlffv4nc810pgh6fggr1is6yq96nk"
   }
  },
  {
@@ -71640,16 +71640,16 @@
   "repo": "martianh/mastodon.el",
   "unstable": {
    "version": [
-    20230305,
-    1245
+    20230307,
+    1324
    ],
    "deps": [
     "persist",
     "request",
     "ts"
    ],
-   "commit": "1e2fd43dbc1f6a4dbea74900ed67e9f328798603",
-   "sha256": "0m41v4qjcs1xp1m2h1fkrmkqs590z1y5a8x886m2sr91v75w7kkm"
+   "commit": "170864113ea5ce459e86446464087ad8e0b7fa12",
+   "sha256": "180v91gmqnj4gy94zcl9hi5gp16dapmkasndn8xs381qcb0p90x8"
   },
   "stable": {
    "version": [
@@ -81721,11 +81721,11 @@
   "repo": "alphapapa/org-bookmark-heading",
   "unstable": {
    "version": [
-    20221022,
-    1422
+    20230307,
+    1901
    ],
-   "commit": "f245c9023df28d6ee545dae4b96a1c237e6965ba",
-   "sha256": "0al7l30xsgp13975mxmp416s7z89v27njv8jcv3fv2czvjzllh5g"
+   "commit": "c65db4ed6a8290fdde879c5fb78f0bc624d311e0",
+   "sha256": "0wjnicqd02nm410rjy78j0i0j6096x6pddc9zx97ya5x2x4g5p5l"
   },
   "stable": {
    "version": [
@@ -84608,8 +84608,8 @@
   "repo": "org-roam/org-roam",
   "unstable": {
    "version": [
-    20230305,
-    1720
+    20230307,
+    1721
    ],
    "deps": [
     "dash",
@@ -84617,8 +84617,8 @@
     "magit-section",
     "org"
    ],
-   "commit": "b5436f3410d76206a0884a64769383dcebc85a1f",
-   "sha256": "0wc76n0hx6z5cdnm75q5vxl2a2hsjhs5mz6inb1bw56xlllg2nsr"
+   "commit": "5c06471c3a11348342719fd9011486455adeb701",
+   "sha256": "1bd52f3pdj5hq0vr5y53g870s35ir3n5ms2d9y6q74xhbi1lj871"
   },
   "stable": {
    "version": [
@@ -99620,11 +99620,11 @@
   "repo": "galdor/rfc-mode",
   "unstable": {
    "version": [
-    20230302,
-    1422
+    20230307,
+    937
    ],
-   "commit": "01b37d63e498eab3ac6ad2588777438cfd4d7f60",
-   "sha256": "1k6zlj419zcvm84df50icy112p43ahw3g4lzr4a9k0jnnfkvyr6z"
+   "commit": "c938c8134e7434b623ebfd92ad22586205cb1c92",
+   "sha256": "17kx7kpawjmps22pavzfjxy9qpwipp921mqbfwlpmqig9q3h5vm9"
   },
   "stable": {
    "version": [
@@ -110696,11 +110696,11 @@
   "repo": "11111000000/tao-theme-emacs",
   "unstable": {
    "version": [
-    20230225,
-    1245
+    20230307,
+    1219
    ],
-   "commit": "4b58447097c2e0a3e5c364b1308b56b37cc3ab7f",
-   "sha256": "14nbx12jvkxq6zxhrp3gyc0v9jyn5zn0dnnyp57kzah5i73sgssz"
+   "commit": "e87f92f051da7d499a16b93fa8c54a70414b6591",
+   "sha256": "0n6ax88ag6rji8ibgs0yrbb816n36irrfi5vp7661qfvw8qqa2l1"
   },
   "stable": {
    "version": [
@@ -110926,15 +110926,15 @@
   "repo": "zevlg/telega.el",
   "unstable": {
    "version": [
-    20230304,
-    1158
+    20230307,
+    1750
    ],
    "deps": [
     "rainbow-identifiers",
     "visual-fill-column"
    ],
-   "commit": "2af8f15c6b7ef1a338a11e479d375a97b647fb45",
-   "sha256": "009x87dywz5l5n4hqribx5mvzfpqmzshkpff6c6jjzh234fyh093"
+   "commit": "66c705a65a0b11c4a6b1999d53eed959b0c5643e",
+   "sha256": "0ggf65h9fxc59lnz02lbphh2d1z0nldwxjmvmgsdzh6hi2mlzsdc"
   },
   "stable": {
    "version": [
@@ -122979,14 +122979,14 @@
   "repo": "ziglang/zig-mode",
   "unstable": {
    "version": [
-    20230121,
-    1229
+    20230307,
+    1215
    ],
    "deps": [
     "reformatter"
    ],
-   "commit": "3cf8ccb55156677b77e0cafbafee8f63dcebfd49",
-   "sha256": "0bsinwy2nh4gwm7r8m6w4v6ksxrcmhbk62rm4fzp7mj2k7hg2584"
+   "commit": "2013d39ee9a62449263939bc8c33a128fe1e90f0",
+   "sha256": "1mmrl2vjkqmhagv4fkjb11m4pba2imzgxjgk7zlg0hmxw27d37i1"
   }
  },
  {
