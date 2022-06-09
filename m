From: "Ryan Rix" <ryan@whatthefuck.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] add myself to maintainers list
Date: Thu, 09 Jun 2022 01:48:09 +0000
Message-ID: <176978.patch.0917fbc2176a@nixpkgs.nixlore.dev>
In-Reply-To: <176978@nixpkgs.nixlore.dev>
References: <176978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176978/commits/0917fbc2176a02afee604fc20690d45aeab6e4db
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 377777993059..3da4f8d1e6d9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14688,4 +14688,11 @@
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
