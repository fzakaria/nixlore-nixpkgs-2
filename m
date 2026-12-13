From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluxer-bin: 2026.1206.41017 -> 2026.1213.22759
Date: Sun, 13 Dec 2026 12:35:56 +0000
Message-ID: <601829.patch.36eec50b87c7@nixpkgs.nixlore.dev>
In-Reply-To: <601829@nixpkgs.nixlore.dev>
References: <601829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601829/commits/36eec50b87c74aded6384ddfb60a4643cbbf383d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fluxer-bin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/fluxer-bin/package.nix b/pkgs/by-name/fl/fluxer-bin/package.nix
index 515b020755c5..007ad6d7f4d4 100644
--- a/pkgs/by-name/fl/fluxer-bin/package.nix
+++ b/pkgs/by-name/fl/fluxer-bin/package.nix
@@ -9,16 +9,16 @@
 
 let
   pname = "fluxer-bin";
-  version = "2026.1206.41017";
+  version = "2026.1213.22759";
 
   sources = {
     x86_64-linux = {
       arch = "x64";
-      hash = "sha256-ITPctJfYit8gY6al/NiEZHQfD2d2fcqbOpz57QUh5Do=";
+      hash = "sha256-0mFveV3gSR+9mhuLIMYpCB8/1hWtEhVEH+euWmxhYzc=";
     };
     aarch64-linux = {
       arch = "arm64";
-      hash = "sha256-o2euLqeNabmgOiJRPvlEv+9EtUvuBhh6jQ30xeCoNwE=";
+      hash = "sha256-ZesrH1Jr8fQ5raQkf4uLMDr3UTLLwXgJphdTOZ3qzy8=";
     };
   };
 
