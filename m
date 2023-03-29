From: "Alex Auvolat" <alex@adnab.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add lx
Date: Wed, 29 Mar 2023 13:15:28 +0000
Message-ID: <223749.patch.635b128ca3b5@nixpkgs.nixlore.dev>
In-Reply-To: <223749@nixpkgs.nixlore.dev>
References: <223749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223749/commits/635b128ca3b5755ea65205c89a5135d022fed62f
X-GitHub-Login: Alexis211
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9ea2f578de3a..7bc67182c0e6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9217,6 +9217,13 @@
     githubId = 2057309;
     name = "Sergey Sofeychuk";
   };
+  lx = {
+    email = "alex@adnab.me";
+    github = "Alexis211";
+    githubId = 101484;
+    matrix = "@lx:deuxfleurs.fr";
+    name = "Alex Auvolat";
+  };
   lxea = {
     email = "nix@amk.ie";
     github = "lxea";
