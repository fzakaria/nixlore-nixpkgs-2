From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.leanprover.lean4: 0.0.240 -> 0.0.246
Date: Mon, 23 Nov 2026 16:50:30 +0000
Message-ID: <592187.patch.9e0ea61dc00a@nixpkgs.nixlore.dev>
In-Reply-To: <592187@nixpkgs.nixlore.dev>
References: <592187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592187/commits/9e0ea61dc00af71499dd76b2dd5bedeb6d24bf0b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/leanprover.lean4/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix b/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix
index 61a0e004cdc8..07635430773d 100644
--- a/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/leanprover.lean4/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "lean4";
     publisher = "leanprover";
-    version = "0.0.240";
-    hash = "sha256-ixkQoXTHsHRB6wf5vmkJ0p8i1NrNyM6U595NY1CvbBE=";
+    version = "0.0.246";
+    hash = "sha256-ts2ir2k7AiDkqIY7SbS7n57xPXZ5qBSweolBNNpQ8Bc=";
   };
 
   meta = {
