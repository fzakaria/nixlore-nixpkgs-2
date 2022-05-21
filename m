From: "gekoke" <gekoke@lazycantina.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update maintainer-list.nix
Date: Sat, 21 May 2022 18:25:32 +0000
Message-ID: <173917.patch.6bd56f842afb@nixpkgs.nixlore.dev>
In-Reply-To: <173917@nixpkgs.nixlore.dev>
References: <173917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173917/commits/6bd56f842afb8def895c82cf8b8930b5fa769fc6
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c527ede49674..3d8f8029499f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14629,10 +14629,11 @@
       longkeyid = "ed25519/B4BE4DE6F6F29B82";
       fingerprint = "EE8A 78FE 4028 C843 C581  AFBC B4BE 4DE6 F6F2 9B82";
     }];
-    snpschaaf = {
-      email = "philipe.schaaf@secunet.com";
-      name = "Philippe Schaaf";
-      github = "snpschaaf";
-      githubId = 105843013;
-    };
+  };
+  snpschaaf = {
+    email = "philipe.schaaf@secunet.com";
+    name = "Philippe Schaaf";
+    github = "snpschaaf";
+    githubId = 105843013;
+  };
 }
