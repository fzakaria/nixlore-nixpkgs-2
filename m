From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmtime_36: 36.0.23 -> 36.0.24
Date: Sat, 12 Dec 2026 22:29:09 +0000
Message-ID: <601556.patch.7ecaf5a75d0f@nixpkgs.nixlore.dev>
In-Reply-To: <601556@nixpkgs.nixlore.dev>
References: <601556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601556/commits/7ecaf5a75d0f3a24e4d57fcc64b7e7e27fe4b7a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wasmtime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wa/wasmtime/package.nix b/pkgs/by-name/wa/wasmtime/package.nix
index 17110da25034..831f3c0e554c 100644
--- a/pkgs/by-name/wa/wasmtime/package.nix
+++ b/pkgs/by-name/wa/wasmtime/package.nix
@@ -19,9 +19,9 @@
 let
   sources = {
     lts-36 = {
-      version = "36.0.23";
-      hash = "sha256-OLZi2p67aLYw8lLajzR/vmBZ/Y+Z+jGkvpZE0GBqs6g=";
-      cargoHash = "sha256-+sDjlI1XHWrXZw50B11Y4A2bJwFCgFMgnCh26i5Jpfg=";
+      version = "36.0.24";
+      hash = "sha256-ZS3K45EorGNFZMGkpOoQ2DVwQ3lbHOGL4DpWV9LEGCM=";
+      cargoHash = "sha256-anFrFPMYpl8WJoPGILvFe/ZjZWwxRSWCp4azk/LfFJs=";
     };
     lts-48 = {
       version = "48.0.10";
