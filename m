From: "Christian Schmid" <christian@schmid.nu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add zzschmidc
Date: Thu, 05 May 2022 10:47:17 +0000
Message-ID: <171645.patch.4825da6c4511@nixpkgs.nixlore.dev>
In-Reply-To: <171645@nixpkgs.nixlore.dev>
References: <171645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171645/commits/4825da6c4511ba555a6d02ccc6dbb27d7cdc7b06
X-GitHub-Login: zzschmidc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3efd6efcefaa..68ae3c3287fd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14679,6 +14679,16 @@
     githubId = 32876;
     name = "Diego Zamboni";
   };
+  zzschmidc = {
+    name = "Christian Schmid";
+    email = "christian@schmid.nu";
+    github = "zzschmidc";
+    githubId = 6686119;
+    keys = [{
+      longkeyid = "rsa4096/0x705DA16CA644E62A";
+      fingerprint = "1C21 D23F 3679 BB40 29B1  20A9 705D A16C A644 E62A";
+    }];
+  };
   turbomack = {
     email = "marek.faj@gmail.com";
     github = "turboMaCk";
