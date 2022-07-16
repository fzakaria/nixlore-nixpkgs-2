From: "Stella" <stellarinfinity@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add keksbg
Date: Sat, 16 Jul 2022 12:23:12 +0000
Message-ID: <181723.patch.9aebffaaa00d@nixpkgs.nixlore.dev>
In-Reply-To: <181723@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723/commits/9aebffaaa00d63454cb6ff82b5b61dd8f0988f9a
X-GitHub-Login: keksbg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index eb86241c2ea3..5da37a62efe6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6615,6 +6615,15 @@
     githubId = 37185887;
     name = "Calvin Kim";
   };
+  keksbg = {
+    email = "keksbg@riseup.net";
+    name = "Stella";
+    github = "keksbg";
+    githubId = 10682187;
+    keys = [{
+      fingerprint = "AB42 1F18 5A19 A160 AD77  9885 3D6D CA5B 6F2C 2A7A";
+    }];
+  };
   keldu = {
     email = "mail@keldu.de";
     github = "keldu";
