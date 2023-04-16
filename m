From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fix: add missing }; in maintainers-list
Date: Sun, 16 Apr 2023 09:23:24 +0000
Message-ID: <226428.patch.da4f3a071ec0@nixpkgs.nixlore.dev>
In-Reply-To: <226428@nixpkgs.nixlore.dev>
References: <226428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226428/commits/da4f3a071ec071633f3c6cd2821d7c6c4570c7ee
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 maintainers/maintainer-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 01cb1999a64f..9c81e0fe0213 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -100,6 +100,7 @@
     name = "Daniel Glinka";
     github = "0xd61";
     githubId = 8351869;
+  };
   _0xMRTT = {
     email = "0xMRTT@proton.me";
     name = "0xMRTT";
