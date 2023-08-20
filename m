From: "Sol Fisher Romanoff" <sol@solfisher.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add sfr
Date: Sun, 20 Aug 2023 16:02:05 +0000
Message-ID: <250375.patch.b6ff8cc72543@nixpkgs.nixlore.dev>
In-Reply-To: <250375@nixpkgs.nixlore.dev>
References: <250375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250375/commits/b6ff8cc72543af85d9422fa96b433d1b07f66911
X-GitHub-Login: nbsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index de2e69d2d231..6cc6a641bcd5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15375,6 +15375,13 @@
       fingerprint = "7246 B6E1 ABB9 9A48 4395  FD11 DC26 B921 A9E9 DBDE";
     }];
   };
+  sfr = {
+    email = "sol@solfisher.com";
+    matrix = "@sfr:enby.space";
+    github = "solfisher";
+    githubId = 57151943;
+    name = "Sol Fisher Romanoff";
+  };
   sfrijters = {
     email = "sfrijters@gmail.com";
     github = "SFrijters";
