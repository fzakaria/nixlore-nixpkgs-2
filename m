From: "Ryan Rix" <ryan@whatthefuck.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/13] add myself to maintainers list
Date: Fri, 24 Jun 2022 23:39:24 +0000
Message-ID: <178901.patch.0f226e714ef8@nixpkgs.nixlore.dev>
In-Reply-To: <178901@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901/commits/0f226e714ef8384efa33d82920c161faea76f595
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 80b7a3d261e8..19800e3c0650 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14669,4 +14669,11 @@
     github = "npatsakula";
     githubId = 23001619;
   };
+
+  rrix = {
+    email = "nixpkgs@whatthefuck.computer";
+    name = "Ryan Rix";
+    github = "rrix";
+    githubId = 138102;
+  };
 }
