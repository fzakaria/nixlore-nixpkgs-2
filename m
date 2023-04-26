From: "Martin Wimpress" <code@flexion.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add flexiondotorg
Date: Wed, 26 Apr 2023 08:18:23 +0000
Message-ID: <228287.patch.eb7b8229ad27@nixpkgs.nixlore.dev>
In-Reply-To: <228287@nixpkgs.nixlore.dev>
References: <228287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228287/commits/eb7b8229ad27efc817434a71481c977d9709df69
X-GitHub-Login: flexiondotorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 201ba0545980..1ed647692475 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5163,6 +5163,13 @@
     githubId = 66178592;
     name = "Pavel Zolotarevskiy";
   };
+  flexiondotorg = {
+    name = "Martin Wimpress";
+    email = "martin@wimpress.org";
+    matrix = "@wimpress:matrix.org";
+    github = "flexiondotorg";
+    githubId = 304639;
+  };
   fliegendewurst = {
     email = "arne.keller@posteo.de";
     github = "FliegendeWurst";
