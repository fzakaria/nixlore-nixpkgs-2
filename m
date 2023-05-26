From: "Victor Freire" <victor@freire.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ionide.ionide-fsharp: 7.5.2 -> 7.5.4
Date: Fri, 26 May 2023 15:26:32 +0000
Message-ID: <234238.patch.c4433d4ae0ca@nixpkgs.nixlore.dev>
In-Reply-To: <234238@nixpkgs.nixlore.dev>
References: <234238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234238/commits/c4433d4ae0cab318d8c02ee7c906863d67eee169
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index f252e39a3ee9..f9b7182356fd 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1581,8 +1581,8 @@ let
         mktplcRef = {
           name = "Ionide-fsharp";
           publisher = "Ionide";
-          version = "7.5.2";
-          sha256 = "sha256-v2fd2vGaGwRnebKiyjyd/2pgWit0H5lhJT+PXWQq0h4=";
+          version = "7.5.4";
+          sha256 = "sha256-cM3ssUzQnqt5WL8UaLYkrmfHscVa2sGa7/UWLXMIHGg=";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/Ionide.Ionide-fsharp/changelog";
