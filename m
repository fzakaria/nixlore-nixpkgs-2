From: =?utf-8?q?Jakub_Koz=C5=82owski?= <kubukoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] vscode-extensions.mishkinf.goto-next-previous-member: 0.0.5 -> 0.0.6
Date: Thu, 03 Feb 2022 03:48:14 +0000
Message-ID: <157935.patch.04012275461f@nixpkgs.nixlore.dev>
In-Reply-To: <157935@nixpkgs.nixlore.dev>
References: <157935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157935/commits/04012275461ffc888e79860a6d18503909f58307
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 85d30af1dbe4..101842f8f8a4 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -1296,8 +1296,8 @@ let
         mktplcRef = {
           name = "goto-next-previous-member";
           publisher = "mishkinf";
-          version = "0.0.5";
-          sha256 = "0kgzap1k924i95al0a63hxcsv8skhaapgfpi9d7vvaxm0fc10l1i";
+          version = "0.0.6";
+          sha256 = "07rpnbkb51835gflf4fpr0v7fhj8hgbhsgcz2wpag8wdzdxc3025";
         };
         meta = {
           license = lib.licenses.mit;
