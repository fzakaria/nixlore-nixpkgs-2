From: "Bryan Hyshka" <bryan@hyshka.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add hyshka
Date: Mon, 06 Dec 2021 18:31:04 +0000
Message-ID: <149095.patch.08aa310feb5e@nixpkgs.nixlore.dev>
In-Reply-To: <149095@nixpkgs.nixlore.dev>
References: <149095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149095/commits/08aa310feb5ec9dbb154b48037eba1d0d7961216
X-GitHub-Login: hyshka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 188936812ab4..a79bc3f210a0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4856,6 +4856,16 @@
     githubId = 12491746;
     name = "Masato Yonekawa";
   };
+  hyshka = {
+    name = "Bryan Hyshka";
+    email = "bryan@hyshka.com";
+    github = "hyshka";
+    githubId = 2090758;
+    keys = [{
+      longkeyid = "rsa2048/0xDB2D93D1BFAAA6EA";
+      fingerprint = "24F4 1925 28C4 8797 E539  F247 DB2D 93D1 BFAA A6EA";
+    }];
+  };
   hyzual = {
     email = "hyzual@gmail.com";
     github = "Hyzual";
