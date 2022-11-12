From: "Edd Steel" <edd@eddsteel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainers: add eddsteel
Date: Sat, 12 Nov 2022 20:47:05 +0000
Message-ID: <200938.patch.ee9a5c93cb9a@nixpkgs.nixlore.dev>
In-Reply-To: <200938@nixpkgs.nixlore.dev>
References: <200938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200938/commits/ee9a5c93cb9a0f170a0889a34f08e9e1f9ea6364
X-GitHub-Login: eddsteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f7c5ba0261d1..dabfc149cc34 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4476,6 +4476,15 @@
     githubId = 1516017;
     name = "Ed Cragg";
   };
+  eddsteel = {
+    email = "edd@eddsteel.com";
+    github = "eddsteel";
+    githubId = 206872;
+    name = "Edd Steel";
+    keys = [{
+      fingerprint = "1BE8 48D7 6C7C 4C51 349D  DDCC 3362 0159 D403 85A0";
+    }];
+  };
   edef = {
     email = "edef@edef.eu";
     github = "edef1c";
