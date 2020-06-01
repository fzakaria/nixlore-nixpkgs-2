From: "Poscat" <poscat@mail.poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add poscat
Date: Mon, 01 Jun 2020 17:49:37 +0000
Message-ID: <89322.patch.ca03063a0b01@nixpkgs.nixlore.dev>
In-Reply-To: <89322@nixpkgs.nixlore.dev>
References: <89322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89322/commits/ca03063a0b01694d6f783d6bc2408163f6b924bb
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f2e33938e051..0684b8d596d3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6953,6 +6953,18 @@
     githubId = 138074;
     name = "Pedro Pombeiro";
   };
+  poscat = {
+    email = "poscat@mail.poscat.moe";
+    github = "poscat0x04";
+    githubId = 53291983;
+    name = "Poscat Tarski";
+    keys = [
+      {
+        longkeyid = "rsa4096/2D2595A00D08ACE0";
+        fingerprint = "48AD DE10 F27B AFB4 7BB0  CCAF 2D25 95A0 0D08 ACE0";
+      }
+    ];
+  };
   pradeepchhetri = {
     email = "pradeep.chhetri89@gmail.com";
     github = "pradeepchhetri";
