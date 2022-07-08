From: "Celeste Fox" <celeste@foxineering.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add celestefox
Date: Fri, 08 Jul 2022 08:18:54 +0000
Message-ID: <180660.patch.e708994f8785@nixpkgs.nixlore.dev>
In-Reply-To: <180660@nixpkgs.nixlore.dev>
References: <180660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180660/commits/e708994f8785b826671277513f883fc1e6f32c99
X-GitHub-Login: celestefox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 975f9f166e29..880c386f5d36 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2108,6 +2108,15 @@
     githubId = 977929;
     name = "Cody Allen";
   };
+  celestefox = {
+    name = "Celeste Fox";
+    email = "celeste@foxgirl.tech";
+    github = "celestefox";
+    githubId = 2127318;
+    keys = [{
+      fingerprint = "3CFA E523 AEBA 8362 9A66  5D5E 361D 4D53 3A25 164A";
+    }];
+  };
   centromere = {
     email = "nix@centromere.net";
     github = "centromere";
