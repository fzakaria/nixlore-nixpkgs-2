From: "Yoav Lavi" <yoav@yoavlavi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] vscode-extensions.gruntfuggly.todo-tree: 0.0.224 -> 0.0.226
Date: Wed, 02 Aug 2023 17:28:34 +0000
Message-ID: <246827.patch.6e5a922b38e1@nixpkgs.nixlore.dev>
In-Reply-To: <246827@nixpkgs.nixlore.dev>
References: <246827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246827/commits/6e5a922b38e1b635a26b2ed3d93babada55964a0
X-GitHub-Login: yoav-lavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 8307af8a085f..230f8c26dcbb 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1742,8 +1742,8 @@ let
         mktplcRef = {
           name = "todo-tree";
           publisher = "Gruntfuggly";
-          version = "0.0.224";
-          sha256 = "sha256-ObFmzAaOlbtWC31JRYR/1y+JK1h22SVDPPRWWqPzrQs=";
+          version = "0.0.226";
+          sha256 = "sha256-Fj9cw+VJ2jkTGUclB1TLvURhzQsaryFQs/+f2RZOLHs=";
         };
         meta = {
           license = lib.licenses.mit;
