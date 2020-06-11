From: "1010" <1010@alsejk.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] maintainers: add Dallos
Date: Thu, 11 Jun 2020 22:01:34 +0000
Message-ID: <90160.patch.e8baa543d1e4@nixpkgs.nixlore.dev>
In-Reply-To: <90160@nixpkgs.nixlore.dev>
References: <90160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90160/commits/e8baa543d1e4d0177e6cede91f8ab5b1c3c4d15c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e16a7ed02f80..9225faba2cc2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1694,6 +1694,16 @@
     githubId = 4331004;
     name = "Naoya Hatta";
   };
+  Dallos = {
+    name = "1010";
+    email = "1010@alsejk.ch";
+    github = "Dallos";
+    githubId = 11308100;
+    keys = [{
+      longkeyid = "ed25519/0x708709C99802E961";
+      fingerprint = "EB5E 6CD0 3C59 41CC 3724  97DE 7087 09C9 9802 E961";
+    }];
+  };
   DamienCassou = {
     email = "damien@cassou.me";
     github = "DamienCassou";
