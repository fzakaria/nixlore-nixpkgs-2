From: "Misha Gusarov" <dottedmag@dottedmag.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add dottedmag
Date: Sun, 28 Feb 2021 10:36:53 +0000
Message-ID: <114635.patch.a44728d4590a@nixpkgs.nixlore.dev>
In-Reply-To: <114635@nixpkgs.nixlore.dev>
References: <114635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114635/commits/a44728d4590a3f28779a8fa74d9a4f51174a5887
X-GitHub-Login: dottedmag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2d122346fca5..2770e20c0087 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2417,6 +2417,16 @@
     githubId = 6806011;
     name = "Robert Schütz";
   };
+  dottedmag = {
+    email = "dottedmag@dottedmag.net";
+    github = "dottedmag";
+    githubId = 16120;
+    name = "Misha Gusarov";
+    keys = [{
+      longkeyid = "rsa4096/0x9D20F6503E338888";
+      fingerprint = "A8DF 1326 9E5D 9A38 E57C  FAC2 9D20 F650 3E33 8888";
+    }];
+  };
   doublec = {
     email = "chris.double@double.co.nz";
     github = "doublec";
