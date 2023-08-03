From: "Anders Bo Rasmussen" <fuzz@fuzz.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add fuzzdk
Date: Thu, 03 Aug 2023 11:13:53 +0000
Message-ID: <246950.patch.e7cc30e924b5@nixpkgs.nixlore.dev>
In-Reply-To: <246950@nixpkgs.nixlore.dev>
References: <246950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246950/commits/e7cc30e924b5611bacbdaced00c712cffae4ddd4
X-GitHub-Login: fuzzdk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c4247443f566..f85c76c0aab9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5853,6 +5853,11 @@
     githubId = 17859309;
     name = "Fuzen";
   };
+  fuzzdk = {
+    github = "fuzzdk";
+    githubId = 12715461;
+    name = "Anders Bo Rasmussen";
+  };
   fwc = {
     github = "fwc";
     githubId = 29337229;
