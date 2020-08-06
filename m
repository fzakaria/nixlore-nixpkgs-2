From: "Jordi Masip" <jordi@masip.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add masipcat
Date: Thu, 06 Aug 2020 21:08:52 +0000
Message-ID: <94820.patch.3a6f3c6e535c@nixpkgs.nixlore.dev>
In-Reply-To: <94820@nixpkgs.nixlore.dev>
References: <94820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94820/commits/3a6f3c6e535c30f5aa656452182ecc8da50c6275
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f1a62d022270..9764b48f8d85 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5087,6 +5087,12 @@
       fingerprint = "B573 5118 0375 A872 FBBF  7770 B629 036B E399 EEE9";
     }];
   };
+  masipcat = {
+    email = "jordi@masip.cat";
+    github = "masipcat";
+    githubId = 775189;
+    name = "Jordi Masip";
+  };
   matejc = {
     email = "cotman.matej@gmail.com";
     github = "matejc";
