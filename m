From: "andr-ec" <andre@carrera.red>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nhost: fix formatting
Date: Tue, 01 Aug 2023 06:53:32 +0000
Message-ID: <246506.patch.b699b7132350@nixpkgs.nixlore.dev>
In-Reply-To: <246506@nixpkgs.nixlore.dev>
References: <246506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246506/commits/b699b71323506a372f88db11972a448857e47327
X-GitHub-Login: andr-ec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nhost/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/nhost/default.nix b/pkgs/development/web/nhost/default.nix
index 7c7fb36aa4f6..a68edf93f263 100644
--- a/pkgs/development/web/nhost/default.nix
+++ b/pkgs/development/web/nhost/default.nix
@@ -1,4 +1,4 @@
-{ 
+{
   buildGoModule
 , fetchFromGitHub
 , lib
