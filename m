From: "TredwellGit" <tredwell@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.33-117 -> 2.33-123
Date: Wed, 23 Feb 2022 04:45:48 +0000
Message-ID: <161461.patch.47e801cc392a@nixpkgs.nixlore.dev>
In-Reply-To: <161461@nixpkgs.nixlore.dev>
References: <161461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161461/commits/47e801cc392afd83784279c0c68cfc6bf3ce7bb1
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/glibc/2.33-master.patch.gz      | Bin 155232 -> 158144 bytes
 pkgs/development/libraries/glibc/common.nix   |   4 ++--
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/glibc/2.33-master.patch.gz b/pkgs/development/libraries/glibc/2.33-master.patch.gz
index 777e94e2b2ea5d258abdbebf8f671f8003327e97..d6f5743de18d0ae488c025805f9ddbdc17254cc3 100644
GIT binary patch
delta 4780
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

delta 1845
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

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index ffec9972d287..f9eec61c17df 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -44,7 +44,7 @@
 
 let
   version = "2.33";
-  patchSuffix = "-117";
+  patchSuffix = "-123";
   sha256 = "sha256-LiVWAA4QXb1X8Layoy/yzxc73k8Nhd/8z9i35RoGd/8=";
 in
 
@@ -63,7 +63,7 @@ stdenv.mkDerivation ({
     [
       /* No tarballs for stable upstream branch, only https://sourceware.org/git/glibc.git and using git would complicate bootstrapping.
           $ git fetch --all -p && git checkout origin/release/2.33/master && git describe
-          glibc-2.33-117-g55446dd8a2
+          glibc-2.33-123-gf341ab08fc
           $ git show --minimal --reverse glibc-2.33.. | gzip -9n --rsyncable - > 2.33-master.patch.gz
 
          To compare the archive contents zdiff can be used.
