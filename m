From: "Vincent Fischer" <fischervincent98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add new maintainer astrobeastie
Date: Tue, 23 Aug 2022 11:36:39 +0000
Message-ID: <188005.patch.e9a5942610d0@nixpkgs.nixlore.dev>
In-Reply-To: <188005@nixpkgs.nixlore.dev>
References: <188005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188005/commits/e9a5942610d09b77e355ba6327a261a60ed96bcf
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6e677fe04b7d..1bd92495f8d3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1186,6 +1186,15 @@
     githubId = 12923;
     name = "Astro";
   };
+  astrobeastie = {
+    email = "fischervincent98@gmail.com";
+    github = "astrobeastie";
+    githubId = 26362368;
+    name = "Vincent Fischer";
+    keys = [{
+      fingerprint = "BF47 81E1 F304 1ADF 18CE  C401 DE16 C7D1 536D A72F";
+    }];
+  };
   astsmtl = {
     email = "astsmtl@yandex.ru";
     github = "astsmtl";
