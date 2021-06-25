From: "Bill Ewanick" <bill@ewanick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.davidanson.vscode-markdownlint: 0.38.0 -> 0.42.1
Date: Fri, 25 Jun 2021 21:02:06 +0000
Message-ID: <128143.patch.e56e87408974@nixpkgs.nixlore.dev>
In-Reply-To: <128143@nixpkgs.nixlore.dev>
References: <128143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128143/commits/e56e8740897402a88af96c0be0dcd2971f2209b7
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 875dd8a61932..e145543855aa 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -285,8 +285,8 @@ let
         mktplcRef = {
           name = "vscode-markdownlint";
           publisher = "DavidAnson";
-          version = "0.38.0";
-          sha256 = "0d6hbsjrx1j8wrmfnvdwsa7sci1brplgxwkmy6sp74va7zxfjnqv";
+          version = "0.42.1";
+          sha256 = "c8c0647e0dd786fe68becca6dc73eade5f4220a26ab9faff8dd813a14b25df51";
         };
         meta = with lib; {
           license = licenses.mit;
