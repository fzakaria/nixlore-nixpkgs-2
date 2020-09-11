From: "Preston Hunt" <me@prestonhunt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: add presto8
Date: Fri, 11 Sep 2020 16:02:08 +0000
Message-ID: <97788.patch.4449f6d60b67@nixpkgs.nixlore.dev>
In-Reply-To: <97788@nixpkgs.nixlore.dev>
References: <97788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97788/commits/4449f6d60b67fbc9cdabb0a75f0fff35a1b994f3
X-GitHub-Login: presto8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b76ce7f92984..50b589dd71c9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6693,6 +6693,12 @@
       fingerprint = "240B 57DE 4271 2480 7CE3  EAC8 4F74 D536 1C4C A31E";
     }];
   };
+  presto8 = {
+    name = "Preston Hunt";
+    email = "me@prestonhunt.com";
+    github = "presto8";
+    githubId = 246631;
+  };
   priegger = {
     email = "philipp@riegger.name";
     github = "priegger";
