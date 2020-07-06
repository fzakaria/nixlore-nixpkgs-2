From: "Fionera" <fionera@fionera.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add fionera
Date: Mon, 06 Jul 2020 00:12:44 +0000
Message-ID: <92390.patch.fde6f9a95a84@nixpkgs.nixlore.dev>
In-Reply-To: <92390@nixpkgs.nixlore.dev>
References: <92390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92390/commits/fde6f9a95a8417520a22b90a1b1b633594552e0f
X-GitHub-Login: fionera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a5814f84d0aa..daab5f4387ea 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2656,6 +2656,12 @@
       fingerprint = "F549 3B7F 9372 5578 FDD3  D0B8 A1BC 8428 323E CFE8";
     }];
   };
+  fionera = {
+    email = "nix@fionera.de";
+    github = "fionera";
+    githubId = 5741401;
+    name = "Tim Windelschmidt";
+  };
   FireyFly = {
     email = "nix@firefly.nu";
     github = "FireyFly";
