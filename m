From: "Wanderson Ferreira" <wand@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add bartuka
Date: Mon, 29 Mar 2021 10:40:11 +0000
Message-ID: <117929.patch.d6048a5a4366@nixpkgs.nixlore.dev>
In-Reply-To: <117929@nixpkgs.nixlore.dev>
References: <117929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117929/commits/d6048a5a43663367adb9ec866cd8f2fa13549f36
X-GitHub-Login: wandersoncferreira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2f9d5ad739c541074029e113b12653c431877370)
---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 14889bdd4ec1..a85f62b37910 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -926,6 +926,16 @@
     githubId = 75235;
     name = "Michael Walker";
   };
+  bartuka = {
+    email = "wand@hey.com";
+    github = "wandersoncferreira";
+    githubId = 17708295;
+    name = "Wanderson Ferreira";
+    keys = [{
+      longkeyid = "rsa4096/0x56840A614DBE37AE";
+      fingerprint = "A3E1 C409 B705 50B3 BF41  492B 5684 0A61 4DBE 37AE";
+    }];
+  };
   basvandijk = {
     email = "v.dijk.bas@gmail.com";
     github = "basvandijk";
