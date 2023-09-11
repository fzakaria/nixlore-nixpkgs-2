From: =?utf-8?q?Bj=C3=B8rnar_Hausken?= <bjornar.hausken@groupm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add hauskens
Date: Mon, 11 Sep 2023 21:06:44 +0000
Message-ID: <254627.patch.a2450018af23@nixpkgs.nixlore.dev>
In-Reply-To: <254627@nixpkgs.nixlore.dev>
References: <254627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254627/commits/a2450018af231f75e7b7ac9eb46148a90a9f719a
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c9564b433e9c..1305980bce70 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6720,6 +6720,15 @@
     githubId = 33969028;
     name = "Sebastian Hasler";
   };
+  hauskens = {
+    email = "hauskens-git@disp.lease";
+    github = "hauskens";
+    githubId = 79340822;
+    name = "Bjørnar Hausken";
+    keys = [{
+      fingerprint = "3582 5B85 66C8 4F36 45C7  EC42 809F 7938 9CB1 8650";
+    }];
+  };
   havvy = {
     email = "ryan.havvy@gmail.com";
     github = "Havvy";
