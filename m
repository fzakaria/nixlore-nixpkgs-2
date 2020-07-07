From: "CRTified" <carl.schneider+github@ruhr-uni-bochum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add CRTified
Date: Tue, 07 Jul 2020 22:48:06 +0000
Message-ID: <92657.patch.099fcb426d16@nixpkgs.nixlore.dev>
In-Reply-To: <92657@nixpkgs.nixlore.dev>
References: <92657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92657/commits/099fcb426d16461c2af8ff0c937a229bf4400eb2
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f6ef3b5443c4..87e3a12ac3a8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1652,6 +1652,16 @@
     githubId = 1222362;
     name = "Matías Lang";
   };
+  CRTified = {
+    email = "carl.schneider+nixos@rub.de";
+    github = "CRTified";
+    githubId = 2440581;
+    name = "Carl Richard Theodor Schneider";
+    keys = [{
+      longkeyid = "rsa4096/0x45BCC1E2709B1788";
+      fingerprint = "2017 E152 BB81 5C16 955C  E612 45BC C1E2 709B 1788";
+    }];
+  };
   cryptix = {
     email = "cryptix@riseup.net";
     github = "cryptix";
