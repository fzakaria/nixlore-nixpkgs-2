From: "Joscha" <joscha@plugh.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] vscode-extensions.haskell.haskell: 2.2.1 -> 2.2.2
Date: Sun, 26 Mar 2023 22:13:06 +0000
Message-ID: <223308.patch.49fe331619e7@nixpkgs.nixlore.dev>
In-Reply-To: <223308@nixpkgs.nixlore.dev>
References: <223308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223308/commits/49fe331619e72ed836ee1546d54d720307d3b176
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 1cd3657194e9..08236bb555a6 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1386,8 +1386,8 @@ let
         mktplcRef = {
           name = "haskell";
           publisher = "haskell";
-          version = "2.2.1";
-          sha256 = "14p9g07zsb3da4ilaasgsdvh3wagfzayqr8ichsf6k5c952zi8fk";
+          version = "2.2.2";
+          sha256 = "sha256-zWdIVdz+kZg7KZQ7LeBCB4aB9wg8dUbkWfzGlM0Fq7Q=";
         };
         meta ={
           license = lib.licenses.mit;
