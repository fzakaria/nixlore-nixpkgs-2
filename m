From: "Dirk Osburg" <github.com@dirk-osburg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] added itcger to list of maintainers
Date: Fri, 14 Jul 2023 12:34:57 +0000
Message-ID: <243463.patch.2f5f30da4c9e@nixpkgs.nixlore.dev>
In-Reply-To: <243463@nixpkgs.nixlore.dev>
References: <243463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243463/commits/2f5f30da4c9ec28c31aca971ba346713e5800e36
X-GitHub-Login: borg1622
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 41da5bc9ae48..36982836ec59 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7183,6 +7183,12 @@
       fingerprint = "1412 816B A9FA F62F D051 1975 D3E1 B013 B463 1293";
     }];
   };
+  itcger = {
+    email = "nixpkgs@dirk-osburg.de";
+    github = "itc-ger";
+    githubId = 17527538;
+    name = "Dirk Osburg";
+  };
   ius = {
     email = "j.de.gram@gmail.com";
     name = "Joerie de Gram";
