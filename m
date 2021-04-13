From: "David Birks" <david@birks.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vscode-extensons.github.github-vscode-theme: 1.1.5 -> 3.0.0
Date: Tue, 13 Apr 2021 15:24:52 +0000
Message-ID: <119342.patch.6280bc5cf5fb@nixpkgs.nixlore.dev>
In-Reply-To: <119342@nixpkgs.nixlore.dev>
References: <119342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119342/commits/6280bc5cf5fb5dbc21ea97fb4ec53897d9ed003d
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 6d6ca873d280..661ef2773f6a 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -412,9 +412,9 @@ let
           mktplcRef = {
             name = "github-vscode-theme";
             publisher = "github";
-            version = "1.1.5";
+            version = "3.0.0";
             sha256 =
-              "10f0098cce026d1f0c855fb7a66ea60b5d8acd2b76126ea94fe7361e49cd9ed2";
+              "1a77mbx75xfsfdlhgzghj9i7ik080bppc3jm8c00xp6781987fpa";
           };
           meta = with lib; {
             description = "GitHub theme for VS Code";
