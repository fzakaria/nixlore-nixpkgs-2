From: "Maxwell Beck" <max@ryt.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] maintainers: Add rytone
Date: Sun, 20 Jun 2021 03:37:54 +0000
Message-ID: <127522.patch.7e83a040fa28@nixpkgs.nixlore.dev>
In-Reply-To: <127522@nixpkgs.nixlore.dev>
References: <127522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127522/commits/7e83a040fa2843e36b201c6d79ad118e9192b1a0
X-GitHub-Login: rastertail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8e18d02698e9..3d3a992cf4e9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9068,6 +9068,16 @@
     githubId = 3280280;
     name = "Ryne Everett";
   };
+  rytone = {
+    email = "max@ryt.one";
+    github = "rytone";
+    githubId = 8082305;
+    name = "Maxwell Beck";
+    keys = [{
+      longkeyid = "rsa2048/0xBB3EFA303760A0DB";
+      fingerprint = "D260 79E3 C2BC 2E43 905B  D057 BB3E FA30 3760 A0DB";
+    }];
+  };
   rzetterberg = {
     email = "richard.zetterberg@gmail.com";
     github = "rzetterberg";
