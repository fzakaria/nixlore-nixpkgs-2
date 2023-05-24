From: "Haseeb Majid" <hello@haseebmajid.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add myself to maintainers
Date: Wed, 24 May 2023 22:23:48 +0000
Message-ID: <233886.patch.d8762314db78@nixpkgs.nixlore.dev>
In-Reply-To: <233886@nixpkgs.nixlore.dev>
References: <233886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233886/commits/d8762314db785bcff987d0730bbe320fcfc1533b
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ae163ca951fa..1784cfc986a0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6391,6 +6391,15 @@
     githubId = 6074754;
     name = "Hlodver Sigurdsson";
   };
+  hmajid2301 = {
+    name = "Haseeb Majid";
+    email = "hello@haseebmajid.dev";
+    github = "hmajid2301";
+    githubId = 998807;
+    keys = [{
+      fingerprint = "A236 785D 59F1 9076 1E9C E8EC 7828 3DB3 D233 E1F9";
+    }];
+  };
   hmenke = {
     name = "Henri Menke";
     email = "henri@henrimenke.de";
