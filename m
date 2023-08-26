From: "Philipp Schmitt" <philipp@schmitt.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add pschmitt
Date: Sat, 26 Aug 2023 14:47:51 +0000
Message-ID: <251613.patch.c8aef93daea3@nixpkgs.nixlore.dev>
In-Reply-To: <251613@nixpkgs.nixlore.dev>
References: <251613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251613/commits/c8aef93daea3d1f5e7edd2399a80da3b507e87a6
X-GitHub-Login: pschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 15cd47f6cc02d..5c17bdf2af5a6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13873,6 +13873,16 @@
     githubId = 33375;
     name = "Peter Sanford";
   };
+  pschmitt = {
+    email = "philipp@schmitt.co";
+    github = "pschmitt";
+    githubId = 37886;
+    name = "Philipp Schmitt";
+    matrix = "@pschmitt:one.ems.host";
+    keys = [{
+      fingerprint = "9FBF 2ABF FB37 F7F3 F502  44E5 DC43 9C47 EACB 17F9";
+    }];
+  };
   pshirshov = {
     email = "pshirshov@eml.cc";
     github = "pshirshov";
