From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maintainer-list.nix: add amjoseph
Date: Wed, 22 Jun 2022 11:13:21 +0000
Message-ID: <178557.patch.1d2813aa086c@nixpkgs.nixlore.dev>
In-Reply-To: <178557@nixpkgs.nixlore.dev>
References: <178557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178557/commits/1d2813aa086ca96313039e45b00d018f4b903f15
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 36a5ee0dadd1..041d10b3ab20 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -698,6 +698,15 @@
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
     github = "AndrewMorsillo";
