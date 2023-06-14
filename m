From: =?utf-8?q?Matthis_G=C3=B6rdel?= <matthis@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add fwc
Date: Wed, 14 Jun 2023 14:47:55 +0000
Message-ID: <237770.patch.08a1cfec3c4a@nixpkgs.nixlore.dev>
In-Reply-To: <237770@nixpkgs.nixlore.dev>
References: <237770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237770/commits/08a1cfec3c4aad18e31695c39d92abd55492f16a
X-GitHub-Login: fwc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 20b2c80841c5..2a8e02019719 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5572,6 +5572,11 @@
     githubId = 17859309;
     name = "Fuzen";
   };
+  fwc = {
+    github = "fwc";
+    githubId = 29337229;
+    name = "mtths";
+  };
   fxfactorial = {
     email = "edgar.factorial@gmail.com";
     github = "fxfactorial";
