From: "Shiryel" <contact@shiryel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add shiryel
Date: Mon, 14 Feb 2022 20:36:04 +0000
Message-ID: <160040.patch.0ad96094120a@nixpkgs.nixlore.dev>
In-Reply-To: <160040@nixpkgs.nixlore.dev>
References: <160040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160040/commits/0ad96094120a5846e038bdf8a34781a3c3ae9b7e
X-GitHub-Login: shiryel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 47f57458569a..d70d2572c193 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11059,6 +11059,16 @@
     github = "shikanime";
     githubId = 22115108;
   };
+  shiryel = {
+    email = "contact@shiryel.com";
+    name = "Shiryel";
+    github = "shiryel";
+    githubId = 35617139;
+    keys = [{
+      longkeyid = "ed25519/0xC4041EA6B32633DE";
+      fingerprint = "AB63 4CD9 3322 BD42 6231  F764 C404 1EA6 B326 33DE";
+    }];
+  };
   shlevy = {
     email = "shea@shealevy.com";
     github = "shlevy";
