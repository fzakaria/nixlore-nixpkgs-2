From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] vscode-extensions.haskell.haskell: 1.1.0 -> 1.4.0
Date: Tue, 22 Jun 2021 02:58:50 +0000
Message-ID: <127741.patch.e6dc82c81161@nixpkgs.nixlore.dev>
In-Reply-To: <127741@nixpkgs.nixlore.dev>
References: <127741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127741/commits/e6dc82c81161116d90932982865388e84eabde6b
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/sources.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/sources.nix b/pkgs/misc/vscode-extensions/sources.nix
index b57a092c36a8..b32bbe7ae8a3 100644
--- a/pkgs/misc/vscode-extensions/sources.nix
+++ b/pkgs/misc/vscode-extensions/sources.nix
@@ -26,14 +26,14 @@
   "eamodio.gitlens" = {
     name = "gitlens";
     publisher = "eamodio";
-    sha256 = "sha256-Ic7eT8WX2GDYIj/aTu1d4m+fgPtXe4YQx04G0awbwnM=";
+    sha256 = "0wy23fnd21jfqw88cyspzf09yvz2bpnlxniz4bc61n4pqm7xxki1";
     version = "11.5.1";
   };
   "haskell.haskell" = {
     name = "haskell";
     publisher = "haskell";
-    sha256 = "1wg06lyk0qn9jd6gi007sg7v0z9z8gwq7x2449d4ihs9n3w5l0gb";
-    version = "1.1.0";
+    sha256 = "1jk702fd0b0aqfryixpiy6sc8njzd1brd0lbkdhcifp0qlbdwki0";
+    version = "1.4.0";
   };
   "jkillian.custom-local-formatters" = {
     name = "custom-local-formatters";
