From: "Erik Zscheile" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add zseri
Date: Sat, 13 Feb 2021 02:18:21 +0000
Message-ID: <112959.patch.a14b65144be2@nixpkgs.nixlore.dev>
In-Reply-To: <112959@nixpkgs.nixlore.dev>
References: <112959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112959/commits/a14b65144be2c2c6028d01bf6c6823b8aef1f0aa
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f46e36c9899e..c2336601fbb2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10686,6 +10686,16 @@
     github = "pulsation";
     githubId = 1838397;
   };
+  zseri = {
+    name = "Erik K. A. Zscheile";
+    email = "zseri.devel@ytrizja.de";
+    github = "zserik";
+    githubId = 1618343;
+    keys = [{
+      longkeyid = "rsa4096/0x229E63AE5644A96D";
+      fingerprint = "7AFB C595 0D3A 77BD B00F  947B 229E 63AE 5644 A96D";
+    }];
+  };
   zupo = {
     name = "Nejc Zupan";
     email = "nejczupan+nix@gmail.com";
