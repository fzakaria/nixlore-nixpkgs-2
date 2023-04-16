From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] fix: remove }; in maintainers
Date: Sun, 16 Apr 2023 09:23:25 +0000
Message-ID: <226428.patch.385e13c18ccd@nixpkgs.nixlore.dev>
In-Reply-To: <226428@nixpkgs.nixlore.dev>
References: <226428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226428/commits/385e13c18ccd70a3c06f6f9a481d399b557c6d9c
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 maintainers/maintainer-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9c81e0fe0213..423285d48ca1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -108,7 +108,6 @@
     githubId = 105598867;
     matrix = "@0xmrtt:envs.net";
   };
-  };
   _1000101 = {
     email = "b1000101@pm.me";
     github = "1000101";
