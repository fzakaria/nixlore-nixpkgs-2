From: "Tris Emmy Wilson" <tris@tris.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add an-empty-string
Date: Sun, 28 Nov 2021 21:30:09 +0000
Message-ID: <147773.patch.4590810a5dae@nixpkgs.nixlore.dev>
In-Reply-To: <147773@nixpkgs.nixlore.dev>
References: <147773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147773/commits/4590810a5dae05be8842f78bf8cbddcee0521f3c
X-GitHub-Login: an-empty-string
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 78c3fcbbf995..c2788a7193bb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -675,6 +675,12 @@
     githubId = 858965;
     name = "Andrew Morsillo";
   };
+  an-empty-string = {
+    name = "Tris Emmy Wilson";
+    email = "tris@tris.fyi";
+    github = "an-empty-string";
+    githubId = 681716;
+  };
   andehen = {
     email = "git@andehen.net";
     github = "andehen";
