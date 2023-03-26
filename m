From: "Joscha" <joscha@plugh.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] vscode-extensions.jkillian.custom-local-formatters: 0.0.4 -> 0.0.6
Date: Sun, 26 Mar 2023 22:13:13 +0000
Message-ID: <223308.patch.197ebcf30509@nixpkgs.nixlore.dev>
In-Reply-To: <223308@nixpkgs.nixlore.dev>
References: <223308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223308/commits/197ebcf3050920ac5fb45bae4a202fc68211326b
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 186553719a1b..a90e158a2abc 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1548,8 +1548,8 @@ let
         mktplcRef = {
           publisher = "jkillian";
           name = "custom-local-formatters";
-          version = "0.0.4";
-          sha256 = "1pmqnc759fq86g2z3scx5xqpni9khcqi5z2kpl1kb7yygsv314gm";
+          version = "0.0.6";
+          sha256 = "sha256-FYDkOuoiF/N24BFG9GOqtTDwq84txmaa1acdzfskf/c=";
         };
         meta = {
           license = lib.licenses.mit;
