From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.gruntfuggly.todo-tree: 0.0.213 -> 0.0.214
Date: Wed, 20 Oct 2021 23:50:32 +0000
Message-ID: <142431.patch.29c4f9e8347a@nixpkgs.nixlore.dev>
In-Reply-To: <142431@nixpkgs.nixlore.dev>
References: <142431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142431/commits/29c4f9e8347afeaf93df979a08a15fa08905fd9a
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index c000bb71bdd9..7fc03228f60d 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -852,8 +852,8 @@ let
         mktplcRef = {
           name = "todo-tree";
           publisher = "Gruntfuggly";
-          version = "0.0.213";
-          sha256 = "0fj7vvaqdldhbzm9dqh2plqlhg34jv5khd690xd87h418sv8rk95";
+          version = "0.0.214";
+          sha256 = "0rwxjnrl44rnhx3183037k6435xs4772p58a37azl5cahsyav1hk";
         };
         meta = with lib; {
           license = licenses.mit;
