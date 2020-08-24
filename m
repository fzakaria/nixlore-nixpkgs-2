From: "Yusuf Bera Ertan" <y.bera003.06@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] maintainers: add yusdacra
Date: Mon, 24 Aug 2020 05:25:32 +0000
Message-ID: <96141.patch.1566bd75204d@nixpkgs.nixlore.dev>
In-Reply-To: <96141@nixpkgs.nixlore.dev>
References: <96141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96141/commits/1566bd75204d700af2330b987c6b29e0cef3cab6
X-GitHub-Login: dhruvio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7c9551519cad..7a24db3bc203 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9138,6 +9138,16 @@
       fingerprint = "85F8 E850 F8F2 F823 F934  535B EC50 6589 9AEA AF4C";
     }];
   };
+  yusdacra = {
+    email = "y.bera003.06@protonmail.com";
+    github = "yusdacra";
+    githubId = 19897088;
+    name = "Yusuf Bera Ertan";
+    keys = [{
+      longkeyid = "rsa2048/0x61807181F60EFCB2";
+      fingerprint = "9270 66BD 8125 A45B 4AC4 0326 6180 7181 F60E FCB2";
+    }];
+  };
   yvesf = {
     email = "yvesf+nix@xapek.org";
     github = "yvesf";
