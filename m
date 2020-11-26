From: "Billy J Rhoades II" <me@brod.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add brodes
Date: Thu, 26 Nov 2020 20:21:23 +0000
Message-ID: <105071.patch.a40d653c7b63@nixpkgs.nixlore.dev>
In-Reply-To: <105071@nixpkgs.nixlore.dev>
References: <105071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105071/commits/a40d653c7b633c09e87160453893ebf02c42729a
X-GitHub-Login: brhoades
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index afcd55a0befa..504e2c389d7d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1252,6 +1252,16 @@
     githubId = 3043718;
     name = "Brett Lyons";
   };
+  brodes = {
+    email = "me@brod.es";
+    github = "brhoades";
+    githubId = 4763746;
+    name = "Billy Rhoades";
+    keys = [{
+      longkeyid = "rsa4096/0x8AE74787A4B7C07E";
+      fingerprint = "BF4FCB85C69989B4ED95BF938AE74787A4B7C07E";
+    }];
+  };
   bryanasdev000 = {
     email = "bryanasdev000@gmail.com";
     github = "bryanasdev000";
