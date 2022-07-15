From: "Ken Matsui" <26405363+ken-matsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add ken-matsui
Date: Fri, 15 Jul 2022 02:19:05 +0000
Message-ID: <181551.patch.f1ce2d43a12e@nixpkgs.nixlore.dev>
In-Reply-To: <181551@nixpkgs.nixlore.dev>
References: <181551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181551/commits/f1ce2d43a12e1c34273751ad25b0e76512f04f29
X-GitHub-Login: ken-matsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6d9da62e2ddf..d8ad052206fd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6615,6 +6615,15 @@
     githubId = 15373888;
     name = "Claudius Holeksa";
   };
+  ken-matsui = {
+    email = "nix@kmatsui.me";
+    github = "ken-matsui";
+    githubId = 26405363;
+    name = "Ken Matsui";
+    keys = [{
+      fingerprint = "3611 8CD3 6DE8 3334 B44A  DDE4 1033 60B3 298E E433";
+    }];
+  };
   kennyballou = {
     email = "kb@devnulllabs.io";
     github = "kennyballou";
