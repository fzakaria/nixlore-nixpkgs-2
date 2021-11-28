From: "TredwellGit" <tredwell@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.33-56 -> 2.33-59
Date: Sun, 28 Nov 2021 18:36:51 +0000
Message-ID: <147748.patch.261cd9d9044d@nixpkgs.nixlore.dev>
In-Reply-To: <147748@nixpkgs.nixlore.dev>
References: <147748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147748/commits/261cd9d9044d69d59b035b976135923ce88d3a33
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98ab93d1915b9fa27fa0854772a2b9c07d155c4a)
---
 .../libraries/glibc/2.33-master.patch.gz      | Bin 63411 -> 65714 bytes
 pkgs/development/libraries/glibc/common.nix   |   4 ++--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.33-master.patch.gz b/pkgs/development/libraries/glibc/2.33-master.patch.gz
index 3dc7774cf8416bfcb829fd28dc4c554295c1bdf8..50f74b15822e9b9fa94b55c722e059a5d650f168 100644
GIT binary patch
delta 4288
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
E0E6ytZvX%Q

delta 1967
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

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 57c2e259e066..6fa46d6d6c10 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -44,7 +44,7 @@
 
 let
   version = "2.33";
-  patchSuffix = "-56";
+  patchSuffix = "-59";
   sha256 = "sha256-LiVWAA4QXb1X8Layoy/yzxc73k8Nhd/8z9i35RoGd/8=";
 in
 
@@ -63,7 +63,7 @@ stdenv.mkDerivation ({
     [
       /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
           $ git fetch --all -p && git checkout origin/release/2.33/master && git describe
-          glibc-2.33-56-g6090cf1330
+          glibc-2.33-59-gf9592d65f2
           $ git show --minimal --reverse glibc-2.33.. | gzip -9n --rsyncable - > 2.33-master.patch.gz
 
          To compare the archive contents zdiff can be used.
