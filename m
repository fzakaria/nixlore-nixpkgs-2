From: "Matthias Wimmer" <m@tthias.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add Matthias Wimmer
Date: Sat, 01 Jul 2023 16:35:10 +0000
Message-ID: <240944.patch.b14d1e3cf2f1@nixpkgs.nixlore.dev>
In-Reply-To: <240944@nixpkgs.nixlore.dev>
References: <240944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240944/commits/b14d1e3cf2f11ba83da23f815da2aace75a816ec
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 23e585871ace..db890d835a5c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10242,6 +10242,15 @@
     githubId = 95194;
     name = "Mauricio Scheffer";
   };
+  mawis = {
+    email = "m@tthias.eu";
+    github = "mawis";
+    githubId = 2042030;
+    name = "Matthias Wimmer";
+    keys = [{
+      fingerprint = "CAEC A12D CE23 37A6 6DFD  17B0 7AC7 631D 70D6 C898";
+    }];
+  };
   maxbrunet = {
     email = "max@brnt.mx";
     github = "maxbrunet";
