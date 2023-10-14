From: "unclamped" <clear6860@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add unclamped
Date: Sat, 14 Oct 2023 03:19:38 +0000
Message-ID: <260983.patch.b0ffea2a3215@nixpkgs.nixlore.dev>
In-Reply-To: <260983@nixpkgs.nixlore.dev>
References: <260983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260983/commits/b0ffea2a32154fd98abee82809fca9cbaa1e524d
X-GitHub-Login: unclamped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9698a503e118..d5fbc6743c83 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18037,6 +18037,16 @@
     githubId = 1607770;
     name = "Ulrik Strid";
   };
+  unclamped = {
+    name = "Maru";
+    email = "clear6860@tutanota.com";
+    matrix = "@unhidden0174:matrix.org";
+    github = "unclamped";
+    githubId = 104658278;
+    keys = [{
+      fingerprint = "57A2 CC43 3068 CB62 89C1  F1DA 9137 BB2E 77AD DE7E";
+    }];
+  };
   unclechu = {
     name = "Viacheslav Lotsmanov";
     email = "lotsmanov89@gmail.com";
