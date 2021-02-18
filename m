From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] add maintainer information
Date: Thu, 18 Feb 2021 13:08:24 +0000
Message-ID: <113597.patch.49ab80089483@nixpkgs.nixlore.dev>
In-Reply-To: <113597@nixpkgs.nixlore.dev>
References: <113597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113597/commits/49ab80089483ee9c591f699dd3d897d73ea0ee2c
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index da8fdd1a64a2..3c0257f585fa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -734,6 +734,12 @@
     githubId = 1296771;
     name = "Anders Riutta";
   };
+  armijnhemel = {
+    email = "armijn@tjaldur.nl";
+    github = "armijnhemel";
+    githubId = 10587952;
+    name = "Armijn Hemel";
+  };
   arnarg = {
     email = "arnarg@fastmail.com";
     github = "arnarg";
