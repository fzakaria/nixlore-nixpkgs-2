From: =?utf-8?q?Patryk_Nied=C5=BAwiedzi=C5=84ski?= <pniedzwiedzinski19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add pniedzwiedzinski
Date: Sat, 17 Apr 2021 21:22:38 +0000
Message-ID: <119750.patch.f5d8ca05dbf8@nixpkgs.nixlore.dev>
In-Reply-To: <119750@nixpkgs.nixlore.dev>
References: <119750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119750/commits/f5d8ca05dbf84dffd9a747c30ac3196a1d88d9e8
X-GitHub-Login: pniedzwiedzinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a4d4b1461688..1422b93c2eba 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11226,6 +11226,16 @@
     github = "yanganto";
     githubId = 10803111;
   };
+  pniedzwiedzinski = {
+    name = "Patryk Niedźwiedziński";
+    email = "pniedzwiedzinski19@gmail.com";
+    github = "pniedzwiedzinski";
+    githubId = 19212948;
+    keys = [{
+      longkeyid = "rsa4096/0xFC6AE50A8309FBE9";
+      fingerprint = "4414 ADCF BF17 155A 7797  D6C4 FC6A E50A 8309 FBE9";
+    }];
+  };
   starcraft66 = {
     name = "Tristan Gosselin-Hane";
     email = "starcraft66@gmail.com";
