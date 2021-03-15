From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] maintainers: add haskie
Date: Mon, 15 Mar 2021 09:37:04 +0000
Message-ID: <116392.patch.70d51765d609@nixpkgs.nixlore.dev>
In-Reply-To: <116392@nixpkgs.nixlore.dev>
References: <116392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116392/commits/70d51765d6090630d0c1fcc86c4e2f1a18497ee0
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 94588050cc4a..a835c22cb6a0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3393,6 +3393,12 @@
       fingerprint = "74B1 F67D 8E43 A94A 7554  0768 9CCC E364 02CB 49A6";
     }];
   };
+  haskie = {
+    name = "Fabian Schneider";
+    email = "faebl.taylor@pm.me";
+    github = "haskie-lambda";
+    githubId = 23012490;
+  };
   haslersn = {
     email = "haslersn@fius.informatik.uni-stuttgart.de";
     github = "haslersn";
