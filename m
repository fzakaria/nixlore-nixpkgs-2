From: "Ebrahim" <dearrude@tfwno.gf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add dearrude
Date: Fri, 18 Jun 2021 00:10:49 +0000
Message-ID: <127276.patch.77e8bf2cc385@nixpkgs.nixlore.dev>
In-Reply-To: <127276@nixpkgs.nixlore.dev>
References: <127276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127276/commits/77e8bf2cc385958a91166e009ce58beab7782947
X-GitHub-Login: DearRude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Ebrahim Nejati on maintainers list
---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9e000409f446..46a91a7e3447 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2381,6 +2381,16 @@
     githubId = 75067;
     name = "Daniel Duan";
   };
+  dearrude = {
+    name = "Ebrahim Nejati";
+    email = "dearrude@tfwno.gf";
+    github = "dearrude";
+    githubId = 30749142;
+    keys = [{
+      longkeyid = "rsa4096/19151E03BF2CF012";
+      fingerprint = "4E35 F2E5 2132 D654 E815  A672 DB2C BC24 2868 6000";
+    }];
+  };
   deepfire = {
     email = "_deepfire@feelingofgreen.ru";
     github = "deepfire";
