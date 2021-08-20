From: "Matthias Totschnig" <matthias@totschnig.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add mth
Date: Fri, 20 Aug 2021 06:04:27 +0000
Message-ID: <134921.patch.7916bf2c77b2@nixpkgs.nixlore.dev>
In-Reply-To: <134921@nixpkgs.nixlore.dev>
References: <134921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134921/commits/7916bf2c77b21b833d1fca36acb6560046ca2296
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index bdce9f9c93ed..b7700b697b1c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7595,6 +7595,16 @@
     githubId = 4996739;
     name = "Masayuki Takeda";
   };
+  mth = {
+    name = "Matthias Totschnig";
+    email = "matthias@totschnig.org";
+    github = "matthias-t";
+    githubId = 26206173;
+    keys = [{
+      longkeyid = "rsa4096/0x5261FB421242D9A1";
+      fingerprint = "53FD 487B DAA0 35BA E250  D415 5261 FB42 1242 D9A1";
+    }];
+  };
   MtP = {
     email = "marko.nixos@poikonen.de";
     github = "MtP76";
