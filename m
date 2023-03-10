From: "iquerejeta" <querejeta.azurmendi@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] maintainers: add Yvan Sraka
Date: Fri, 10 Mar 2023 13:43:36 +0000
Message-ID: <220486.patch.d0fd3e475e03@nixpkgs.nixlore.dev>
In-Reply-To: <220486@nixpkgs.nixlore.dev>
References: <220486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220486/commits/d0fd3e475e0338edff2a529783404a053dcc6071
X-GitHub-Login: iquerejeta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e949be5878c2..67516f7c2455 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17992,6 +17992,16 @@
       fingerprint = "9F19 3AE8 AA25 647F FC31  46B5 416F 303B 43C2 0AC3";
     }];
   };
+  yvan = {
+    email = "yvan@sraka.xyz";
+    github = "yvan-sraka";
+    githubId = 705213;
+    keys = [{
+      fingerprint = "FE9A 953C 97E4 54FE 6598  BFDD A4FB 3EAA 6F45 2379";
+    }];
+    matrix = "@/yvan:matrix.org";
+    name = "Yvan Sraka";
+  };
   yvesf = {
     email = "yvesf+nix@xapek.org";
     github = "yvesf";
