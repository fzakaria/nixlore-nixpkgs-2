From: "Jason O'Conal" <lovek323@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awscli: 1.18.150 -> 1.18.185
Date: Tue, 24 Nov 2020 23:11:04 +0000
Message-ID: <104816.patch.16c6608fd1d0@nixpkgs.nixlore.dev>
In-Reply-To: <104816@nixpkgs.nixlore.dev>
References: <104816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104816/commits/16c6608fd1d0073081a9b908cb01f2e75b8e4a1e
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colorama/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/colorama/default.nix b/pkgs/development/python-modules/colorama/default.nix
index 063491845827..2a8093003980 100644
--- a/pkgs/development/python-modules/colorama/default.nix
+++ b/pkgs/development/python-modules/colorama/default.nix
@@ -18,4 +18,3 @@ buildPythonPackage rec {
     description = "Cross-platform colored terminal text";
   };
 }
-
