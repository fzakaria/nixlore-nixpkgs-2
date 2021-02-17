From: =?utf-8?q?Florian_Str=C3=B6ger?= <florian@florianstroeger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add preisschild
Date: Wed, 17 Feb 2021 22:52:23 +0000
Message-ID: <113525.patch.e94eb0b121ad@nixpkgs.nixlore.dev>
In-Reply-To: <113525@nixpkgs.nixlore.dev>
References: <113525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113525/commits/e94eb0b121adfd521329c437ab6ea0f4786370d3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f829d2cd92e800ed5f29e8d3f49321dd6b6deee)
---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f2f03deaceab..c49c3fc6e35f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6715,6 +6715,12 @@
       fingerprint = "240B 57DE 4271 2480 7CE3  EAC8 4F74 D536 1C4C A31E";
     }];
   };
+  preisschild = {
+    email = "florian@florianstroeger.com";
+    github = "Preisschild";
+    githubId = 11898437;
+    name = "Florian Ströger";
+  };
   priegger = {
     email = "philipp@riegger.name";
     github = "priegger";
