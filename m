From: "Veselin Ivanov" <v3s1ez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add v3s1e
Date: Sat, 25 Mar 2023 23:16:29 +0000
Message-ID: <223154.patch.b2fe18c4944a@nixpkgs.nixlore.dev>
In-Reply-To: <223154@nixpkgs.nixlore.dev>
References: <223154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223154/commits/b2fe18c4944a4798740026df65e5c49f9653785e
X-GitHub-Login: veselyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 03a68e5af690..8e1dc9a53c8d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15765,6 +15765,15 @@
     github = "deviant";
     githubId = 68829907;
   };
+  v3s1e = {
+    name = "Veselin Ivanov";
+    email = "v3s1ez@gmail.com";
+    github = "v3s1e";
+    githubId = 51268394;
+    keys = [{
+      fingerprint = "87CF 5D9C 165C 0161 15F4  FED2 B09D DF9D 424E 10D3";
+    }];
+  };
   vaci = {
     email = "vaci@vaci.org";
     github = "vaci";
