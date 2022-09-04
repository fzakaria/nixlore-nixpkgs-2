From: "night" <903bdd24-af4f-4d5a-8499-d5008a128f26@potato.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add self to maintainers list
Date: Sun, 04 Sep 2022 09:16:01 +0000
Message-ID: <189698.patch.44582f5de4e5@nixpkgs.nixlore.dev>
In-Reply-To: <189698@nixpkgs.nixlore.dev>
References: <189698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189698/commits/44582f5de4e526acd203ad09dda567579bdcf4fe
X-GitHub-Login: gpl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f2697542783d..1df3168dd5ff 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4884,6 +4884,12 @@
       fingerprint = "B9D5 0EDF E95E ECD0 C135  00A9 56E9 3C2F B6B0 8BDB";
     }];
   };
+  gpl = {
+    email = "nixos-6c64ce18-bbbc-414f-8dcb-f9b6b47fe2bc@isopleth.org";
+    github = "gpl";
+    githubId = 39648069;
+    name = "isogram";
+  };
   gpyh = {
     email = "yacine.hmito@gmail.com";
     github = "yacinehmito";
