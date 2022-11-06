From: "gekoke" <gekoke@lazycantina.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add gekoke
Date: Sun, 06 Nov 2022 02:18:52 +0000
Message-ID: <199805.patch.39e75359495b@nixpkgs.nixlore.dev>
In-Reply-To: <199805@nixpkgs.nixlore.dev>
References: <199805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199805/commits/39e75359495bd6630ec913a330e751d4f5b50a80
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index aad541ad0c96..3fc7b74c7128 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4961,6 +4961,15 @@
     githubId = 313929;
     name = "Gabriel Ebner";
   };
+  gekoke = {
+    email = "gekoke@lazycantina.xyz";
+    github = "gekoke";
+    githubId = 63151928;
+    name = "gekoke";
+    keys = [{
+      fingerprint = "EE8A 78FE 4028 C843 C581  AFBC B4BE 4DE6 F6F2 9B82";
+    }];
+  };
   genofire = {
     name = "genofire";
     email = "geno+dev@fireorbit.de";
