From: "jonathanfishbein1" <jonathanfishbein@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] vscode-extensions.haskell.haskell: 1.61 -> 1.7.1
Date: Sat, 08 Jan 2022 19:40:52 +0000
Message-ID: <154035.patch.03d89f94c96f@nixpkgs.nixlore.dev>
In-Reply-To: <154035@nixpkgs.nixlore.dev>
References: <154035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154035/commits/03d89f94c96fc8019ac9b5e042e928f603647fb0
X-GitHub-Login: jonathanfishbein1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index f1107d866cc2..1650fd45c1ba 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -866,8 +866,8 @@ let
         mktplcRef = {
           name = "haskell";
           publisher = "haskell";
-          version = "1.6.1";
-          sha256 = "1l6nrbqkq1p62dkmzs4sy0rxbid3qa1104s3fd9fzkmc1sldzgsn";
+          version = "1.7.1";
+          sha256 = "UWdj2J5z5cTUsfvlU++LRil0tEiAH2AFb1AwBsfMvoY=";
         };
         meta = with lib; {
           license = licenses.mit;
