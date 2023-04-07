From: "Nico Jensch" <root@dr460nf1r3.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add dr460nf1r3
Date: Fri, 07 Apr 2023 14:03:26 +0000
Message-ID: <225161.patch.983e657b6f17@nixpkgs.nixlore.dev>
In-Reply-To: <225161@nixpkgs.nixlore.dev>
References: <225161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225161/commits/983e657b6f1774add45dea6b5aeb2527c93de857
X-GitHub-Login: dr460nf1r3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index eb4ccd5f15da..a71b8008c0cf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4041,6 +4041,15 @@
     githubId = 108501;
     name = "David Pflug";
   };
+  dr460nf1r3 = {
+    email = "root@dr460nf1r3.org";
+    github = "dr460nf1r3";
+    githubId = 12834713;
+    name = "Nico Jensch";
+    keys = [{
+      fingerprint = "D245 D484 F357 8CB1 7FD6  DA6B 67DB 29BF F3C9 6757";
+    }];
+  };
   dramaturg = {
     email = "seb@ds.ag";
     github = "dramaturg";
