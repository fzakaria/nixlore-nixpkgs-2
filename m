From: "Matthieu Barthel" <matthieu@imatt.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/37] clipqr: add myself as maintainer
Date: Sun, 14 Aug 2022 05:59:48 +0000
Message-ID: <186572.patch.8c476769881f@nixpkgs.nixlore.dev>
In-Reply-To: <186572@nixpkgs.nixlore.dev>
References: <186572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186572/commits/8c476769881fa62661a37303f53b2e0d763111ba
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d0ffaa2408ef..0955354fa910 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8166,6 +8166,15 @@
     githubId = 427866;
     name = "Matthias Beyer";
   };
+  MatthieuBarthel = {
+    email = "matthieu@imatt.ch";
+    name = "Matthieu Barthel";
+    github = "MatthieuBarthel";
+    githubId = 435534;
+    keys = [{
+      fingerprint = "80EB 0F2B 484A BB80 7BEF  4145 BA23 F10E AADC 2E26";
+    }];
+  };
   matthuszagh = {
     email = "huszaghmatt@gmail.com";
     github = "matthuszagh";
