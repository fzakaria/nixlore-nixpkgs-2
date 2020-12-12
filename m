From: "Lyle Mantooth" <lyle.mantooth@primasupply.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add islandusurper
Date: Sat, 12 Dec 2020 20:30:32 +0000
Message-ID: <106789.patch.189e9f18ce12@nixpkgs.nixlore.dev>
In-Reply-To: <106789@nixpkgs.nixlore.dev>
References: <106789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106789/commits/189e9f18ce12c0f6dd20e7e9675f63e9714fbe5c
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9bcb1c54957f..06b3854e05de 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3733,6 +3733,16 @@
       fingerprint = "1412 816B A9FA F62F D051 1975 D3E1 B013 B463 1293";
     }];
   };
+  islandusurper = {
+    email = "ashagua@gmail.com";
+    name = "Lyle Mantooth";
+    github = "IslandUsurper";
+    githubId = 17701;
+    keys = [{
+      longkeyid = "rsa3072/0x6DB52EAE123A5789";
+      fingerprint = "CA84 771F 492B C486 E07D  255C 6DB5 2EAE 123A 5789";
+    }];
+  };
   ivan = {
     email = "ivan@ludios.org";
     github = "ivan";
