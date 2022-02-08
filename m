From: "Eric Drechsel" <eric@pdxhub.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add edrex to maintainers list
Date: Tue, 08 Feb 2022 00:22:53 +0000
Message-ID: <158529.patch.3472d757747b@nixpkgs.nixlore.dev>
In-Reply-To: <158529@nixpkgs.nixlore.dev>
References: <158529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158529/commits/3472d757747b9452dcb0110926141d0e2f738152
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 97179337e778..d647a222bc64 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3932,6 +3932,16 @@
     github = "edlimerkaj";
     githubId = 71988351;
   };
+  edrex = {
+    email = "ericdrex@gmail.com";
+    github = "edrex";
+    githubId = 14615;
+    keys = [{
+      fingerprint = "AC47 2CCC 9867 4644 A9CF  EB28 1C5C 1ED0 9F66 6824";
+    }];
+    matrix = "@edrex:matrix.org";
+    name = "Eric Drechsel";
+  };
   ehllie = {
     email = "me@ehllie.xyz";
     github = "ehllie";
