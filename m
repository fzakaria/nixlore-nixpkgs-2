From: "Adrian Filip" <realadrianfilip@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Format with editorconfig
Date: Mon, 20 Feb 2023 21:00:14 +0000
Message-ID: <217360.patch.65e4e18c217d@nixpkgs.nixlore.dev>
In-Reply-To: <217360@nixpkgs.nixlore.dev>
References: <217360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217360/commits/65e4e18c217d4ba77a30f1fc530b279b4c35c552
X-GitHub-Login: adrianfilip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/giter8/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/giter8/default.nix b/pkgs/development/tools/giter8/default.nix
index af0dbebfa5e0..adbf9b6672e3 100644
--- a/pkgs/development/tools/giter8/default.nix
+++ b/pkgs/development/tools/giter8/default.nix
@@ -17,4 +17,4 @@ in stdenv.mkDerivation {
     chmod +x $out/bin/g8
   '';
   propagatedBuildInputs = [ ];
-}
\ No newline at end of file
+}
