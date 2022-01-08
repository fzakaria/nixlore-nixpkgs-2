From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update pkgs/misc/vscode-extensions/default.nix
Date: Sat, 08 Jan 2022 19:40:54 +0000
Message-ID: <154035.patch.50f8516602f4@nixpkgs.nixlore.dev>
In-Reply-To: <154035@nixpkgs.nixlore.dev>
References: <154035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154035/commits/50f8516602f4a549967a04580a6569b50599d808
X-GitHub-Login: jonathanfishbein1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 1650fd45c1ba..f8f892613bac 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -867,7 +867,7 @@ let
           name = "haskell";
           publisher = "haskell";
           version = "1.7.1";
-          sha256 = "UWdj2J5z5cTUsfvlU++LRil0tEiAH2AFb1AwBsfMvoY=";
+          sha256 = "sha256-UWdj2J5z5cTUsfvlU++LRil0tEiAH2AFb1AwBsfMvoY=";
         };
         meta = with lib; {
           license = licenses.mit;
