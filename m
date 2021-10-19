From: "Evils" <evils.devils@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kicad-unstable: 2021-11-10 -> 6.0.0-rc1
Date: Tue, 19 Oct 2021 22:50:13 +0000
Message-ID: <142261.patch.a340d8cfe03c@nixpkgs.nixlore.dev>
In-Reply-To: <142261@nixpkgs.nixlore.dev>
References: <142261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142261/commits/a340d8cfe03c83b103dfd0e46f492d05a8cbf5f5
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/kicad/versions.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/electronics/kicad/versions.nix b/pkgs/applications/science/electronics/kicad/versions.nix
index 92ec34f58b85..0ead3fd98726 100644
--- a/pkgs/applications/science/electronics/kicad/versions.nix
+++ b/pkgs/applications/science/electronics/kicad/versions.nix
@@ -27,14 +27,14 @@
   };
   "kicad-unstable" = {
     kicadVersion = {
-      version =			"2021-11-10";
+      version =			"6.0.0-rc1";
       src = {
-        rev =			"7b4d5b2312903472a7253ce3c6527cff97e21ff3";
-        sha256 =		"1d20pxknkja0r51gp1jl0yv4pcr9m649qwwh8b9wmk05c3ahlpy1";
+        rev =			"9fb05440b3ef3073613ecdeba6112aeb6b26c4df";
+        sha256 =		"1j0hd6bpmd80dyvy9mz4n4rr8f849bdwdd4vs8vfbsswf0gxj734";
       };
     };
     libVersion = {
-      version =			"2021-11-10";
+      version =			"6.0.0-rc1";
       libSources = {
         i18n.rev =		"e89d9a89bec59199c1ade56ee2556591412ab7b0";
         i18n.sha256 =		"04zaqyhj3qr4ymyd3k5vjpcna64j8klpsygcgjcv29s3rdi8glfl";
