From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.amazonwebservices.amazon-q-vscode: 2.9.0 -> 2.12.0
Date: Sun, 22 Nov 2026 05:49:57 +0000
Message-ID: <591602.patch.d025418b2556@nixpkgs.nixlore.dev>
In-Reply-To: <591602@nixpkgs.nixlore.dev>
References: <591602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591602/commits/d025418b255611438b4f0578937346e29ee3b2d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/amazonwebservices.amazon-q-vscode/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/amazonwebservices.amazon-q-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/amazonwebservices.amazon-q-vscode/default.nix
index 8e12e4c0337a..5cd8bcfac491 100644
--- a/pkgs/applications/editors/vscode/extensions/amazonwebservices.amazon-q-vscode/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/amazonwebservices.amazon-q-vscode/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
   mktplcRef = {
     name = "amazon-q-vscode";
     publisher = "AmazonWebServices";
-    version = "2.9.0";
-    hash = "sha256-i+cHw7DPkxPhWpCsqcrF5L2xX6/DwS/k3cYBSYWIyvg=";
+    version = "2.12.0";
+    hash = "sha256-OqBZVcwH8cAdONvWUBxhOymaQ5LHTQb+xv9me/kwlhs=";
   };
 
   meta = {
