From: "Netali" <me@netali.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add netali
Date: Wed, 13 Jul 2022 18:03:06 +0000
Message-ID: <181380.patch.ee3f0d0fff32@nixpkgs.nixlore.dev>
In-Reply-To: <181380@nixpkgs.nixlore.dev>
References: <181380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181380/commits/ee3f0d0fff3280a9d9d651dadc4481783a3d57c8
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6d9da62e2ddf..163a7ad336a8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9033,6 +9033,15 @@
     github = "nessdoor";
     githubId = 25993494;
   };
+  netali = {
+    name = "Jennifer Graul";
+    email = "me@netali.de";
+    github = "NetaliDev";
+    githubId = 15304894;
+    keys = [{
+      fingerprint = "F729 2594 6F58 0B05 8FB3  F271 9C55 E636 426B 40A9";
+    }];
+  };
   netcrns = {
     email = "jason.wing@gmx.de";
     github = "netcrns";
