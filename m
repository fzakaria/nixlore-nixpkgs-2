From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 63/68] Remove duplication in maintainers list.
Date: Mon, 01 Aug 2022 01:27:04 +0000
Message-ID: <184394.patch.799e97a7c530@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/799e97a7c5305010e5ea365c100080db62da78f7
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 87c5b90bde9b..80b7e04371bc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15288,12 +15288,6 @@
     github = "dfithian";
     githubId = 8409320;
   };
-  bezmuth = {
-    email = "benkel97@protonmail.com";
-    name = "Ben Kelly";
-    github = "bezmuth";
-    githubId = 31394095;
-  };
   nikstur = {
     email = "nikstur@outlook.com";
     name = "nikstur";
