From: "mirrorwitch" <mirrorwitch@transmom.love>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add mirrorwitch
Date: Wed, 04 Oct 2023 16:56:42 +0000
Message-ID: <259030.patch.0f5ee019be4c@nixpkgs.nixlore.dev>
In-Reply-To: <259030@nixpkgs.nixlore.dev>
References: <259030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259030/commits/0f5ee019be4cb7153248c53b1b75bae45f7a9ee0
X-GitHub-Login: mirrorwitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 068b1ad3d798..b25c581458e5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11560,6 +11560,15 @@
     githubId = 1776903;
     name = "Andrew Abbott";
   };
+  mirrorwitch = {
+    email = "mirrorwitch@transmom.love";
+    github = "mirrorwitch";
+    githubId = 146672255;
+    name = "mirrorwitch";
+    keys = [{
+        fingerprint = "C3E7 F8C4 9CBC 9320 D360  B117 8516 D0FA 7D8F 58FC";
+    }];
+  };
   Misaka13514 = {
     name = "Misaka13514";
     email = "Misaka13514@gmail.com";
