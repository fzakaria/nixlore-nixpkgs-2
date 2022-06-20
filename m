From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/41] maintainers/maintainer-list.nix: add amjoseph (self)
Date: Mon, 20 Jun 2022 12:25:35 +0000
Message-ID: <178320.patch.766596164ef1@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/766596164ef19b18260ee41849343b85e17612ca
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0bdeaee25a03..629e2be423a1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -698,6 +698,16 @@
     githubId = 5149377;
     name = "Amine Chikhaoui";
   };
+  amjoseph = {
+    name = "Adam Megacz Joseph";
+    email = "adam@westernsemico.com";
+    github = "a-m-joseph";
+    githubId = 54836058;
+    keys = [{
+      longkeyid = "rsa3072/0xE70247B64C13EEBE";
+      fingerprint = "AD25 6548 09B0 F2A5 D246  1AFF E702 47B6 4C13 EEBE";
+    }];
+  };
   amorsillo = {
     email = "andrew.morsillo@gmail.com";
     github = "AndrewMorsillo";
