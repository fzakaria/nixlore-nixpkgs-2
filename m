From: "TredwellGit" <tredwell@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.33-59 -> 2.33-62
Date: Sun, 02 Jan 2022 14:20:39 +0000
Message-ID: <153216.patch.291a3b291817@nixpkgs.nixlore.dev>
In-Reply-To: <153216@nixpkgs.nixlore.dev>
References: <153216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153216/commits/291a3b29181791825a5b9b1adf78e063e24e2dfa
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit afcb6d3e10a11914d6f7a7ab155c6c8a27c74e8a)
---
 .../libraries/glibc/2.33-master.patch.gz      | Bin 65714 -> 69704 bytes
 pkgs/development/libraries/glibc/common.nix   |   4 ++--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.33-master.patch.gz b/pkgs/development/libraries/glibc/2.33-master.patch.gz
index 50f74b15822e9b9fa94b55c722e059a5d650f168..aecf1550feffdb6cce55dad4088b4f6f0fe6dbae 100644
GIT binary patch
delta 8309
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
ZJ8e2sc(ISiV;8}H41u*m*&H{R833LYN<9Do

delta 4288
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
E0LedZHUIzs

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 6fa46d6d6c10..1bc5bf08ee46 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -44,7 +44,7 @@
 
 let
   version = "2.33";
-  patchSuffix = "-59";
+  patchSuffix = "-62";
   sha256 = "sha256-LiVWAA4QXb1X8Layoy/yzxc73k8Nhd/8z9i35RoGd/8=";
 in
 
@@ -63,7 +63,7 @@ stdenv.mkDerivation ({
     [
       /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
           $ git fetch --all -p && git checkout origin/release/2.33/master && git describe
-          glibc-2.33-59-gf9592d65f2
+          glibc-2.33-62-gc493f6a0e4
           $ git show --minimal --reverse glibc-2.33.. | gzip -9n --rsyncable - > 2.33-master.patch.gz
 
          To compare the archive contents zdiff can be used.
