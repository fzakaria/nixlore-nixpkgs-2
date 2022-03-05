From: "Jens Schneider" <jens.schneider.ac@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add jensac to maintainers list
Date: Sat, 05 Mar 2022 10:22:03 +0000
Message-ID: <162871.patch.db379d62304c@nixpkgs.nixlore.dev>
In-Reply-To: <162871@nixpkgs.nixlore.dev>
References: <162871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162871/commits/db379d62304c52b15ce39e88aab90908880aa47c
X-GitHub-Login: JensAc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e803c5ceb4d3..13cbd37cf25c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5637,6 +5637,16 @@
     githubId = 9425955;
     name = "Jean-François Labonté";
   };
+  jensac = {
+    email = "jens.schneider.ac@posteo.de";
+    github = "jensac";
+    githubId = 17930863;
+    name = "Jens Schneider";
+    keys = [{
+      longkeyid = "rsa4096/0x955C9CF126CE94C3";
+      fingerprint = "B6CB 48B1 8625 6F28 B29F  1E22 955C 9CF1 26CE 94C3";
+    }];
+  };
   jensbin = {
     email = "jensbin+git@pm.me";
     github = "jensbin";
