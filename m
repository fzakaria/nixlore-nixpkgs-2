From: "Jean-Francois Chevrette" <jfchevrette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add jfchevrette to maintainers
Date: Thu, 17 Feb 2022 23:57:29 +0000
Message-ID: <160524.patch.7e15e4663186@nixpkgs.nixlore.dev>
In-Reply-To: <160524@nixpkgs.nixlore.dev>
References: <160524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160524/commits/7e15e46631863a0fd7c18d35c04263a9a18e5a12
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 359687c5b0ea6c2509c013693d51360bf0c90fe3)
---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9d6910aff4a2..6221a48c4568 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5417,6 +5417,16 @@
     githubId = 143075;
     name = "James Felix Black";
   };
+  jfchevrette = {
+    email = "jfchevrette@gmail.com";
+    github = "jfchevrette";
+    githubId = 3001;
+    name = "Jean-Francois Chevrette";
+    keys = [{
+      longkeyid = "rsa4096/0x67A0585801290DC6";
+      fingerprint = "B612 96A9 498E EECD D5E9  C0F0 67A0 5858 0129 0DC6";
+    }];
+  };
   jflanglois = {
     email = "yourstruly@julienlanglois.me";
     github = "jflanglois";
