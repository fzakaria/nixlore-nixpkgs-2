From: "Adam Simpson" <adam@adamsimpson.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] feat: add asimpson to maintainer-list
Date: Wed, 21 Jun 2023 20:17:33 +0000
Message-ID: <239048.patch.fb2ded8b03bb@nixpkgs.nixlore.dev>
In-Reply-To: <239048@nixpkgs.nixlore.dev>
References: <239048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239048/commits/fb2ded8b03bb1ee9360684ff65a138b00aecdc51
X-GitHub-Login: asimpson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 39fb1ca3b58d..4604407099c2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1499,6 +1499,12 @@
     githubId = 11037075;
     name = "Ashley Hooper";
   };
+  asimpson = {
+    email = "adam@adamsimpson.net";
+    github = "asimpson";
+    githubId = 1048831;
+    name = "Adam Simpson";
+  };
   aske = {
     email = "aske@fmap.me";
     github = "aske";
