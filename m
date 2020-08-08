From: "meutraa" <paul@lost.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] androidStudioPackages.beta: 4.1.0.14 -> 4.1.0.15
Date: Sat, 08 Aug 2020 11:04:20 +0000
Message-ID: <94935.patch.dfb923ee9de7@nixpkgs.nixlore.dev>
In-Reply-To: <94935@nixpkgs.nixlore.dev>
References: <94935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94935/commits/dfb923ee9de77dbfab41842c135f181779636c09
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index c699f111e1e0..c0c01d7a76c9 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -13,9 +13,9 @@ let
     sha256Hash = "15vm7fvi8c286wx9f28z6ysvm8wqqda759qql0zy9simwx22gy7j";
   };
   betaVersion = {
-    version = "4.1.0.14"; # "Android Studio 4.1 Beta 4"
-    build = "201.6667167";
-    sha256Hash = "11lkwcbzdl86cyz4lci65cx9z5jjhrc4z40maqx2r5hw1xka9290";
+    version = "4.1.0.15"; # "Android Studio 4.1 Beta 5"
+    build = "201.6692364";
+    sha256Hash = "16gn3yz6fld717slzhdpz49hpl4vi4bk0yda6z5gbnig1a6lh81q";
   };
   latestVersion = { # canary & dev
     version = "4.2.0.5"; # "Android Studio 4.2 Canary 5"
