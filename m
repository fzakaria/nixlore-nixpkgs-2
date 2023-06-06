From: =?utf-8?q?Yannik_B=C3=B6ttcher?= <yannikboettcher@outlook.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opensycl: add maintainer
Date: Tue, 06 Jun 2023 12:42:22 +0000
Message-ID: <236274.patch.2b41b90ace98@nixpkgs.nixlore.dev>
In-Reply-To: <236274@nixpkgs.nixlore.dev>
References: <236274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236274/commits/2b41b90ace980cfa1ed79b9e60893532f37037a0
X-GitHub-Login: yboettcher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1cc16179a1d2..1d5487728a02 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17935,6 +17935,12 @@
     githubId = 73759599;
     name = "Yaya";
   };
+  yboettcher = {
+    name = "Yannik Böttcher";
+    github = "yboettcher";
+    githubId = 39460066;
+    email = "yannikboettcher@outlook.de";
+  };
   ydlr = {
     name = "ydlr";
     email = "ydlr@ydlr.io";
