From: "David Birks" <david@birks.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensons.github.github-vscode-theme: 3.0.0 -> 4.0.2
Date: Fri, 16 Apr 2021 22:05:57 +0000
Message-ID: <119666.patch.c95c22129fc5@nixpkgs.nixlore.dev>
In-Reply-To: <119666@nixpkgs.nixlore.dev>
References: <119666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119666/commits/c95c22129fc597e509d1377befbb59fe7c316728
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 197aacb48a0a..c49c2b89dbd2 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -427,8 +427,8 @@ let
           mktplcRef = {
             name = "github-vscode-theme";
             publisher = "github";
-            version = "3.0.0";
-            sha256 = "1a77mbx75xfsfdlhgzghj9i7ik080bppc3jm8c00xp6781987fpa";
+            version = "4.0.2";
+            sha256 = "06mysdwjh7km874rrk0xc0xxaqx15b4a7x1i8dly440h8w3ng5bs";
           };
           meta = with lib; {
             description = "GitHub theme for VS Code";
