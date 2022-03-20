From: "nixpkgs-upkeep-bot" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jax: 0.3.4 -> 0.3.4
Date: Sun, 20 Mar 2022 00:10:43 +0000
Message-ID: <164913.patch.df7da82b698c@nixpkgs.nixlore.dev>
In-Reply-To: <164913@nixpkgs.nixlore.dev>
References: <164913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164913/commits/df7da82b698c27756a71802e6714f3c8db3256fe
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jax/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
index 332cac3133cc..421091d4a78d 100644
--- a/pkgs/development/python-modules/jax/default.nix
+++ b/pkgs/development/python-modules/jax/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "google";
     repo = pname;
     rev = "jax-v${version}";
-    sha256 = "sha256-RZqSJP2vtt8U6nmftV2VzfkMGkkk3100QqsjI7PpQbc=";
+    sha256 = "1ds1x6rj68xb88s5vpr494d0ryfdjmfvb7vrx8adzdmgzlj956j5";
   };
 
   patches = [
