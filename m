From: "rayanpiro" <46218596+rayanpiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] Update pkgs/development/python-modules/dagger-io/default.nix
Date: Fri, 09 Jun 2023 20:12:53 +0000
Message-ID: <236916.patch.6096314f9cab@nixpkgs.nixlore.dev>
In-Reply-To: <236916@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916/commits/6096314f9cab301b1b58ae437d68383e8ca3bd82
X-GitHub-Login: rayanpiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/dagger-io/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
index 8a9dc12272ed..c9f43bf3d8ce 100644
--- a/pkgs/development/python-modules/dagger-io/default.nix
+++ b/pkgs/development/python-modules/dagger-io/default.nix
@@ -38,7 +38,6 @@ buildPythonPackage rec {
     attrs
     beartype
     cattrs
-    colorama
     gql
     graphql-core
     httpx
