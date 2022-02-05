From: "TredwellGit" <tredwell@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.33-108 -> 2.33-117
Date: Sat, 05 Feb 2022 18:00:10 +0000
Message-ID: <158265.patch.c1f21674806a@nixpkgs.nixlore.dev>
In-Reply-To: <158265@nixpkgs.nixlore.dev>
References: <158265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158265/commits/c1f21674806a82d3a8906059bbc60769bb95a4ad
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f02dc538002d6a0d7724c318e41447ceeec9d4e7)
---
 .../libraries/glibc/2.33-master.patch.gz      | Bin 147266 -> 155232 bytes
 pkgs/development/libraries/glibc/common.nix   |   4 ++--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.33-master.patch.gz b/pkgs/development/libraries/glibc/2.33-master.patch.gz
index 49ffd4a7441cb59744eedbdda9cee072d931d868..777e94e2b2ea5d258abdbebf8f671f8003327e97 100644
GIT binary patch
delta 8296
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
A@&Et;

delta 267
zcmaE`hx5=sj)oS-Elh59^@q!aS=*9sbSzw2$hF~=r?L6v%f?1Vp4$w}&9|DUeA46b
zapt_!-nf#nNWD!n;}ow;qczvZj|VoHTgt7mkh4+c3gY33F36VN^TUDL>NdOG`~XJZ
zolRj$fq_X&`KB|etEcD*P1JMvC><X%X*H*%6(5JqU8lcu4mwMG?9<cZs+AJhyTFb8
zOO>cfvdJ7~r^k0=WSyOwV;(y<%g(Kd5jBxHtmMPnd#J{NyCH!~^vV^Hg4Ly5*RNc8
zcu6hJR4~htQzS)8%)VL3j`JTYZ}#D@O=3D3ht|uOnlRlL$j$J%-Em4;dD*A7nvkax
XCBiE;CQfY^ie`wkj$|xd$Hf2uFJ5Lb

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 9a84a5f8167a..ffec9972d287 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -44,7 +44,7 @@
 
 let
   version = "2.33";
-  patchSuffix = "-108";
+  patchSuffix = "-117";
   sha256 = "sha256-LiVWAA4QXb1X8Layoy/yzxc73k8Nhd/8z9i35RoGd/8=";
 in
 
@@ -63,7 +63,7 @@ stdenv.mkDerivation ({
     [
       /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
           $ git fetch --all -p && git checkout origin/release/2.33/master && git describe
-          glibc-2.33-108-g3e2a15c666
+          glibc-2.33-117-g55446dd8a2
           $ git show --minimal --reverse glibc-2.33.. | gzip -9n --rsyncable - > 2.33-master.patch.gz
 
          To compare the archive contents zdiff can be used.
