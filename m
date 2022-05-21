From: "gekoke" <gekoke@lazycantina.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Add gekoke to maintainer-list.nix
Date: Sat, 21 May 2022 18:25:28 +0000
Message-ID: <173917.patch.afb7dfb925dc@nixpkgs.nixlore.dev>
In-Reply-To: <173917@nixpkgs.nixlore.dev>
References: <173917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173917/commits/afb7dfb925dcb57a7d72f574241a1647f1c67e52
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0083993e7ef3..603f2e1078af 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14582,4 +14582,15 @@
       fingerprint = "41EA 00B4 00F9 6970 1CB2  D3AF EF90 E3E9 8B8F 5C0B";
     }];
   };
+  gekoke = {
+    email = "gekoke@lazycantina.xyz";
+    matrix = "@gekoke:matrix.org";
+    github = "gekoke";
+    githubId = 63151928;
+    name = "gekoke";
+    keys = [{
+      longkeyid = "ed25519/B4BE4DE6F6F29B82";
+      fingerprint = "EE8A 78FE 4028 C843 C581  AFBC B4BE 4DE6 F6F2 9B82";
+    }];
+  };
 }
