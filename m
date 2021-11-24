From: "ElXreno" <elxreno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_android-studio-beta:_2021.1.1.16_=E2=86=92_2021.1.1?= =?utf-8?q?.17?=
Date: Wed, 24 Nov 2021 09:21:50 +0000
Message-ID: <147242.patch.d31a6f104252@nixpkgs.nixlore.dev>
In-Reply-To: <147242@nixpkgs.nixlore.dev>
References: <147242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147242/commits/d31a6f10425240bba0673edbfd346e965f55d625
X-GitHub-Login: ElXreno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/android-studio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 5a94abf2f7dd..e6b9a1680722 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -13,8 +13,8 @@ let
     sha256Hash = "10gpwb130bzp6a9g958cjqcb2gsm0vdgm08nm5xy45xdh54nxjfg";
   };
   betaVersion = {
-    version = "2021.1.1.16"; # "Android Studio Bumblebee (2021.1.1) Beta 3"
-    sha256Hash = "pgmBWzq/5RHJTc41kzB43tbsjvrWx9BJ7UKsR8AO0V4=";
+    version = "2021.1.1.17"; # "Android Studio Bumblebee (2021.1.1) Beta 4"
+    sha256Hash = "5WLUgCmdrK0PArc4eQQTNbEokq4DReKRwsZOWKb+Td4=";
   };
   latestVersion = { # canary & dev
     version = "2021.2.1.3"; # "Android Studio Chipmunk (2021.2.1) Canary 3"
