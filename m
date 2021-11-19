From: "Josh Cooper" <josh@cooper.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add jc
Date: Fri, 19 Nov 2021 11:20:12 +0000
Message-ID: <146613.patch.86aef2a8c7ad@nixpkgs.nixlore.dev>
In-Reply-To: <146613@nixpkgs.nixlore.dev>
References: <146613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146613/commits/86aef2a8c7ad3753ed51ca5f4175f6a50a2b41e4
X-GitHub-Login: joshua-cooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ca162d3ddba7..19cdd164c408 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5462,6 +5462,12 @@
     githubId = 221929;
     name = "Jean-Baptiste Giraudeau";
   };
+  jc = {
+    name = "Josh Cooper";
+    email = "josh@cooper.is";
+    github = "joshua-cooper";
+    githubId = 35612334;
+  };
   jceb = {
     name = "jceb";
     email = "jceb@e-jc.de";
