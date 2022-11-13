From: "Benjamin Edward Webb" <benjaminedwardwebb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] make me a nixpkgs maintainer
Date: Sun, 13 Nov 2022 03:17:37 +0000
Message-ID: <200977.patch.e065a546dde6@nixpkgs.nixlore.dev>
In-Reply-To: <200977@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977/commits/e065a546dde6c0bca8b472f7fcb1939cbea610cf
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 33d6bcd382f3..f5defb410580 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1671,6 +1671,15 @@
       fingerprint = "D35E C9CE E631 638F F1D8  B401 6F0E 410D C3EE D02";
     }];
   };
+  benjaminedwardwebb = {
+    name = "Ben Webb";
+    email = "benjaminedwardwebb@gmail.com";
+    github = "benjaminedwardwebb";
+    githubId = 7118777;
+    keys = [{
+      fingerprint = "E9A3 7864 2165 28CE 507C  CA82 72EA BF75 C331 CD25";
+    }];
+  };
   benley = {
     email = "benley@gmail.com";
     github = "benley";
