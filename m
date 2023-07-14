From: "Andrew Kvapil" <git@viluon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add viluon
Date: Fri, 14 Jul 2023 11:09:51 +0000
Message-ID: <243451.patch.d344c8deffd6@nixpkgs.nixlore.dev>
In-Reply-To: <243451@nixpkgs.nixlore.dev>
References: <243451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243451/commits/d344c8deffd6313b66baaae86c02b8bbd259d1b3
X-GitHub-Login: viluon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 41da5bc9ae48..b78db0c310d7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17318,6 +17318,12 @@
       fingerprint = "5814 50EB 6E17 E715 7C63  E7F1 9879 8C3C 4D68 8D6D";
     }];
   };
+  viluon = {
+    email = "nix@viluon.me";
+    github = "viluon";
+    githubId = 7235381;
+    name = "Ondřej Kvapil";
+  };
   vincentbernat = {
     email = "vincent@bernat.ch";
     github = "vincentbernat";
