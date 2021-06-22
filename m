From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] vscode-extensions.ms-python.vscode-pylance: 2020.11.2 -> 2021.6.2
Date: Tue, 22 Jun 2021 02:58:51 +0000
Message-ID: <127741.patch.06cd78d58cb6@nixpkgs.nixlore.dev>
In-Reply-To: <127741@nixpkgs.nixlore.dev>
References: <127741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127741/commits/06cd78d58cb6e5d89ce301cccdff82a4517f1331
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/sources.nix b/pkgs/misc/vscode-extensions/sources.nix
index b32bbe7ae8a3..8a6b0a352272 100644
--- a/pkgs/misc/vscode-extensions/sources.nix
+++ b/pkgs/misc/vscode-extensions/sources.nix
@@ -55,9 +55,9 @@
   };
   "ms-python.vscode-pylance" = {
     name = "vscode-pylance";
-    publisher = "MS-python";
-    sha256 = "0n2dm21vgzir3hx1m3pmx7jq4zy3hdxfsandd2wv5da4fs9b5g50";
-    version = "2020.11.2";
+    publisher = "ms-python";
+    sha256 = "13ci4rgz97kjfhb60z95dzbhq2rq8kxi4wn9wp2xzaqgf50zx0v8";
+    version = "2021.6.2";
   };
   "ms-toolsai.jupyter" = {
     name = "jupyter";
