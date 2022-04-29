From: "Tobias Pankrath" <tobias@pankrath.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ldc: 1.27.1 -> 1.29.0
Date: Fri, 29 Apr 2022 13:18:12 +0000
Message-ID: <170910.patch.3605193b0fcb@nixpkgs.nixlore.dev>
In-Reply-To: <170910@nixpkgs.nixlore.dev>
References: <170910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170910/commits/3605193b0fcb574924b068625989cd72a89eac54
X-GitHub-Login: Panke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ldc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
index 317fbdba8bb3..32b279ec7550 100644
--- a/pkgs/development/compilers/ldc/default.nix
+++ b/pkgs/development/compilers/ldc/default.nix
@@ -1,4 +1,4 @@
 import ./generic.nix {
-  version = "1.27.1";
-  ldcSha256 = "1775001ba6n8w46ln530kb5r66vs935ingnppgddq8wqnc0gbj4k";
+  version = "1.29.0";
+  ldcSha256 = "0MBm65ZUZ2JdnF51wAxYNFG5/6NjYB+eNydcqKiuoUA=";
 }
