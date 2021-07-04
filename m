From: "Alex Zero" <joseph@marsden.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add citadelcore
Date: Sun, 04 Jul 2021 22:24:30 +0000
Message-ID: <129279.patch.b3f09a606465@nixpkgs.nixlore.dev>
In-Reply-To: <129279@nixpkgs.nixlore.dev>
References: <129279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129279/commits/b3f09a606465f9ce078994054fc7ff0c7dbeb4ca
X-GitHub-Login: RealityAnomaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0526fa162202..8a1a32eb8aa7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1915,6 +1915,16 @@
     githubId = 3956062;
     name = "Simon Lackerbauer";
   };
+  citadelcore = {
+    email = "alex@arctarus.co.uk";
+    github = "citadelcore";
+    githubId = 5567402;
+    name = "Alex Zero";
+    keys = [{
+      longkeyid = "rsa4096/0xA51550EDB450302C";
+      fingerprint = "A0AA 4646 B8F6 9D45 4553  5A88 A515 50ED B450 302C";
+    }];
+  };
   cizra = {
     email = "todurov+nix@gmail.com";
     github = "cizra";
