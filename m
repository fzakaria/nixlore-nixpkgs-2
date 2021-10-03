From: "Ivan" <ivan.d.balashov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] add myself @almostnobody to maintainer-list.nix
Date: Sun, 03 Oct 2021 15:20:53 +0000
Message-ID: <140386.patch.726fd18cc88f@nixpkgs.nixlore.dev>
In-Reply-To: <140386@nixpkgs.nixlore.dev>
References: <140386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140386/commits/726fd18cc88fc0bf82ae4569a3c156ef6ea4c4b1
X-GitHub-Login: almostnobody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7b2356094ea0..066f1c1ba19f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12638,5 +12638,11 @@
     github = "mbprtpmnr";
     githubId = 88109321;
   };
+  almostnobody = {
+    name = "AlmostNobody";
+    email = "almost0nobody@gmail.com";
+    github = "almostnobody";
+    githubId = 1583339;
+  };
 
-}
+  }
