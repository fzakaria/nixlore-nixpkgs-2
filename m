From: "Phil R" <git@phrogg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] added myself as a maintainer
Date: Fri, 11 Nov 2022 22:52:11 +0000
Message-ID: <200773.patch.02c8888784f5@nixpkgs.nixlore.dev>
In-Reply-To: <200773@nixpkgs.nixlore.dev>
References: <200773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200773/commits/02c8888784f54704d9b6896e944144044db3f91a
X-GitHub-Login: phrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bda7211ec2ff..fccde8a3e9db 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10751,6 +10751,12 @@
     githubId = 301903;
     name = "Chip Collier";
   };
+  phrogg = {
+    name = "Phil Roggenbuck";
+    email = "nixpkgs@phrogg.de";
+    github = "phrogg";
+    githubId = 1367949;
+  };
   phryneas = {
     email = "mail@lenzw.de";
     github = "phryneas";
