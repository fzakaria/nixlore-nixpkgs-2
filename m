From: "Wanderson Ferreira" <wand@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add bartuka
Date: Sun, 28 Mar 2021 20:44:34 +0000
Message-ID: <117908.patch.2f9d5ad739c5@nixpkgs.nixlore.dev>
In-Reply-To: <117908@nixpkgs.nixlore.dev>
References: <117908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117908/commits/2f9d5ad739c541074029e113b12653c431877370
X-GitHub-Login: wandersoncferreira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b08dbcd8de9d..1b2b037832df 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1036,6 +1036,16 @@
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
