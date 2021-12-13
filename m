From: "Daniel Poelzleithner" <poelzleithner@b1-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] poelzi: add myself to maintainer list
Date: Mon, 13 Dec 2021 22:38:06 +0000
Message-ID: <150603.patch.c682c778f36b@nixpkgs.nixlore.dev>
In-Reply-To: <150603@nixpkgs.nixlore.dev>
References: <150603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150603/commits/c682c778f36b2e01d4e0530c2bbf2c27c9930836
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 22dc8578b26f..a41f0b525ad9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9383,6 +9383,12 @@
       fingerprint = "2CD2 B030 BD22 32EF DF5A  008A 3618 20A4 5DB4 1E9A";
     }];
   };
+  poelzi = {
+    email = "nix@poelzi.org";
+    github = "poelzi";
+    githubId = 66107;
+    name = "Daniel Poelzleithner";
+  };
   polendri = {
     email = "paul@ijj.li";
     github = "polendri";
