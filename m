From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] nimPackages.astpatternmatching: update
Date: Wed, 02 Aug 2023 14:41:52 +0000
Message-ID: <246800.patch.bad9a2e96818@nixpkgs.nixlore.dev>
In-Reply-To: <246800@nixpkgs.nixlore.dev>
References: <246800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246800/commits/bad9a2e96818ab21f7517546b1b594f50c9f0048
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/nim-packages/astpatternmatching/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/nim-packages/astpatternmatching/default.nix b/pkgs/development/nim-packages/astpatternmatching/default.nix
index 6f1137ac7045..c5c5a988bd5d 100644
--- a/pkgs/development/nim-packages/astpatternmatching/default.nix
+++ b/pkgs/development/nim-packages/astpatternmatching/default.nix
@@ -3,6 +3,6 @@
 fetchFromGitHub {
   owner = "krux02";
   repo = "ast-pattern-matching";
-  rev = "87f7d163421af5a4f5e5cb6da7b93278e6897e96";
-  sha256 = "19mb5bb6riia8380p5dpc3q0vwgrj958dd6p7vw8vkvwiqrzg6zq";
+  rev = "eb8b99d595517fd5d41ccc954edb896267f2db78";
+  hash = "sha256-wPIiFr8OfXM7Hyh5o2aQXnlgkqLf0FennN6zzVTGgY4=";
 }
