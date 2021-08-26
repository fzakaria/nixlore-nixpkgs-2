From: "TredwellGit" <tredwell@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.33-49 -> 2.33-50
Date: Thu, 26 Aug 2021 06:21:47 +0000
Message-ID: <135753.patch.22b6677be526@nixpkgs.nixlore.dev>
In-Reply-To: <135753@nixpkgs.nixlore.dev>
References: <135753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135753/commits/22b6677be526f943320a6a0be7e56eaeb1278ad7
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/glibc/2.33-master.patch.gz      | Bin 58508 -> 59430 bytes
 pkgs/development/libraries/glibc/common.nix   |   4 ++--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.33-master.patch.gz b/pkgs/development/libraries/glibc/2.33-master.patch.gz
index 95edf3cfedd57b7db9782c88de575a9a8a9f176c..4a287d5c9ca148a2e852930b3437e94bbd7751dc 100644
GIT binary patch
delta 4193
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
MvT9z5H$#{i0IelA-2eap

delta 3264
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
T&fn)r{UtAQLE!UVPi6)HhHGj0

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index d2d7b6cc064c..fe8fd6d80c6d 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -42,7 +42,7 @@
 
 let
   version = "2.33";
-  patchSuffix = "-49";
+  patchSuffix = "-50";
   sha256 = "sha256-LiVWAA4QXb1X8Layoy/yzxc73k8Nhd/8z9i35RoGd/8=";
 in
 
@@ -61,7 +61,7 @@ stdenv.mkDerivation ({
     [
       /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
           $ git fetch --all -p && git checkout origin/release/2.33/master && git describe
-          glibc-2.33-49-g22d37364ae
+          glibc-2.33-50-gc6cadbf83a
           $ git show --minimal --reverse glibc-2.33.. | gzip -9n --rsyncable - > 2.33-master.patch.gz
 
          To compare the archive contents zdiff can be used.
