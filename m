From: =?utf-8?q?Lars_M=C3=BChmel?= <larsmuehmel@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add burniintree
Date: Sun, 24 Sep 2023 09:57:05 +0000
Message-ID: <257062.patch.f22a48193459@nixpkgs.nixlore.dev>
In-Reply-To: <257062@nixpkgs.nixlore.dev>
References: <257062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257062/commits/f22a481934594d1ceda7c4eb5715e34267e95300
X-GitHub-Login: BurNiinTRee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 183b0963f35f..b8ceb0ffe526 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2642,6 +2642,15 @@
     githubId = 37375448;
     name = "Buildit";
   };
+  burniintree = {
+    name = "Lars Mühmel";
+    email = "larsmuehmel@web.de";
+    github = "BurNiinTRee";
+    githubId = 7968493;
+    keys = [{
+      fingerprint = "2BC4 CCAD FA56 133A 551C  F38C 4106 FBAD F456 6EAC";
+    }];
+  };
   bwlang = {
     email = "brad@langhorst.com";
     github = "bwlang";
