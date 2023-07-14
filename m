From: "dmo" <dmo@dmo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] added itcger to list of maintainers
Date: Fri, 14 Jul 2023 07:49:59 +0000
Message-ID: <243425.patch.910ddf7dc927@nixpkgs.nixlore.dev>
In-Reply-To: <243425@nixpkgs.nixlore.dev>
References: <243425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243425/commits/910ddf7dc92780e9c3a60ae7b69367357b888739
X-GitHub-Login: borg1622
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b9a86fb0fd2e..4f43aaf70aea 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7177,6 +7177,12 @@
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
