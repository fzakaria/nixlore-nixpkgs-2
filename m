From: "Legion Orsetti" <fwam@queereen.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add fwam
Date: Wed, 11 Oct 2023 16:44:03 +0000
Message-ID: <260485.patch.0516547dae4a@nixpkgs.nixlore.dev>
In-Reply-To: <260485@nixpkgs.nixlore.dev>
References: <260485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260485/commits/0516547dae4ad274658fbd8e83dd9fedff841e4f
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e019ab7b0339c078c8a84498bfb3fe9ceb09ce32)
---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 28048f18ebb4..c06940bafbec 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5544,6 +5544,15 @@
     githubId = 17859309;
     name = "Fuzen";
   };
+  fwam = {
+    name = "Legion Orsetti";
+    email = "fwam@queereen.dev";
+    github = "fwam";
+    githubId = 113541944;
+    keys = [{
+      fingerprint = "3822 20B8 57ED 0602 3786  8A7A 18E1 AE22 D704 B4FC";
+    }];
+  };
   fxfactorial = {
     email = "edgar.factorial@gmail.com";
     github = "fxfactorial";
