From: "rayanpiro" <46218596+rayanpiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] Update pkgs/development/python-modules/dagger-io/default.nix
Date: Fri, 09 Jun 2023 20:12:52 +0000
Message-ID: <236916.patch.031b4eeb1a35@nixpkgs.nixlore.dev>
In-Reply-To: <236916@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916/commits/031b4eeb1a35018bac1d69d6c371cafdb5b326df
X-GitHub-Login: rayanpiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/dagger-io/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
index d6f2785a06bf..8a9dc12272ed 100644
--- a/pkgs/development/python-modules/dagger-io/default.nix
+++ b/pkgs/development/python-modules/dagger-io/default.nix
@@ -45,7 +45,6 @@ buildPythonPackage rec {
     platformdirs
     poetry-core
     rich
-    shellingham
     strawberry-graphql
     typer
     typing-extensions
