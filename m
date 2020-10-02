From: "Denys Pavlov" <me@denys.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add meatcar
Date: Fri, 02 Oct 2020 05:46:17 +0000
Message-ID: <99359.patch.59c4870a9691@nixpkgs.nixlore.dev>
In-Reply-To: <99359@nixpkgs.nixlore.dev>
References: <99359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99359/commits/59c4870a9691d23fd4372af53fff740e4e66cfab
X-GitHub-Login: meatcar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 33e34fbab333..35cf19572e24 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5452,6 +5452,12 @@
       fingerprint = "D709 03C8 0BE9 ACDC 14F0  3BFB 77BF E531 397E DE94";
     }];
   };
+  meatcar = {
+    email = "nixpkgs@denys.me";
+    github = "meatcar";
+    githubId = 191622;
+    name = "Denys Pavlov";
+  };
   meditans = {
     email = "meditans@gmail.com";
     github = "meditans";
