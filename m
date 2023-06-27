From: "PassiveLemon" <lemonl3mn@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Revert "maintainers: add passivelemon"
Date: Tue, 27 Jun 2023 01:02:35 +0000
Message-ID: <240023.patch.c007f24ac4a4@nixpkgs.nixlore.dev>
In-Reply-To: <240023@nixpkgs.nixlore.dev>
References: <240023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240023/commits/c007f24ac4a4af19d5952785f4a9c7e361671e23
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3d9f7616dc56a0e80a87ad3dc72269db243db2b3.
---
 maintainers/maintainer-list.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 32ada04aa197..47d418ba77bc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5797,12 +5797,6 @@
     githubId = 34658064;
     name = "Grace Dinh";
   };
-  passivelemon = {
-    email = "jeremyseber@gmail.com";
-    github = "PassiveLemon";
-    githubId = 72527881;
-    name = "PassiveLemon";
-  };
   gebner = {
     email = "gebner@gebner.org";
     github = "gebner";
