From: "Joscha" <joscha@plugh.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] vscode-extensions.github.vscode-pull-request-github: 0.55.2022120109 -> 0.61.2023032418
Date: Sun, 26 Mar 2023 22:13:01 +0000
Message-ID: <223308.patch.a2f3fa0ff3ff@nixpkgs.nixlore.dev>
In-Reply-To: <223308@nixpkgs.nixlore.dev>
References: <223308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223308/commits/a2f3fa0ff3ffc2d38ce34dd58b081f39279f2beb
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 9984650173e2..b361f413713a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1305,8 +1305,8 @@ let
           mktplcRef = {
             name = "vscode-pull-request-github";
             publisher = "github";
-            version = "0.55.2022120109";
-            sha256 = "036gfgj3iyz4w3j74zhx3zh7m7rmakm2lg0h7mm11lqbpfwwrki1";
+            version = "0.61.2023032418";
+            sha256 = "sha256-pCFq0lAMH3fno4/BtHJHhS4hX1KqxsPf4wEmAm66Y8E=";
           };
           meta = { license = lib.licenses.mit; };
         };
