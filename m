From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Add lukegb maintainer definition
Date: Sat, 27 Jun 2020 23:30:16 +0000
Message-ID: <91696.patch.d45bbe1638f2@nixpkgs.nixlore.dev>
In-Reply-To: <91696@nixpkgs.nixlore.dev>
References: <91696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91696/commits/d45bbe1638f231b8cac64d7b56107c2790895b61
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e8e2eff26c88..566ed9186f68 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4713,6 +4713,12 @@
     githubId = 34683288;
     name = "Luke Bentley-Fox";
   };
+  "lukegb" = {
+    email = "nit@lukegb.com";
+    github = "lukegb";
+    githubId = 246745;
+    name = "Luke Granger-Brown";
+  };
   lukego = {
     email = "luke@snabb.co";
     github = "lukego";
