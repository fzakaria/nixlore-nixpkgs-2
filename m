From: "Earth Engine" <earthengine@skiff.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add earthengine
Date: Mon, 26 Jun 2023 03:48:53 +0000
Message-ID: <239860.patch.85b47261a17a@nixpkgs.nixlore.dev>
In-Reply-To: <239860@nixpkgs.nixlore.dev>
References: <239860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239860/commits/85b47261a17a6b27bd75cf33a4d076ad6395d00c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 776e2b38c867..a5e9b2edf678 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4460,6 +4460,12 @@
     githubId = 424946;
     name = "James Earl Douglas";
   };
+  earthengine = {
+    email = "earthengine@skiff.com";
+    github = "ee2500";
+    githubId = 134107129;
+    name = "EarthEngine";
+  };
   ebbertd = {
     email = "daniel@ebbert.nrw";
     github = "ebbertd";
