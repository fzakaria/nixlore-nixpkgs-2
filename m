From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/maintainer-list.nix: add amjoseph (self)
Date: Sun, 17 Jul 2022 04:00:08 +0000
Message-ID: <181800.patch.d6779dfa05b3@nixpkgs.nixlore.dev>
In-Reply-To: <181800@nixpkgs.nixlore.dev>
References: <181800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181800/commits/d6779dfa05b3b23a67bb4252f1c3feb8027aa541
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 40c834d97518..3e3f51ace2c0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -725,6 +725,15 @@
     githubId = 5149377;
     name = "Amine Chikhaoui";
   };
+  amjoseph = {
+    name = "Adam Megacz Joseph";
+    email = "adam@westernsemico.com";
+    github = "amjoseph-nixpkgs";
+    githubId = 54836058;
+    keys = [{
+      fingerprint = "AD25 6548 09B0 F2A5 D246  1AFF E702 47B6 4C13 EEBE";
+    }];
+  };
   amorsillo = {
     email = "andrew.morsillo@gmail.com";
     github = "evelant";
