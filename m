From: "0xmRTT" <0xmRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] fix: add missing ;
Date: Sun, 16 Apr 2023 09:23:22 +0000
Message-ID: <226428.patch.d1df481212b9@nixpkgs.nixlore.dev>
In-Reply-To: <226428@nixpkgs.nixlore.dev>
References: <226428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226428/commits/d1df481212b94755af3df7b017a4afbc15327579
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c2e4c9837f02..01cb1999a64f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -102,7 +102,7 @@
     githubId = 8351869;
   _0xMRTT = {
     email = "0xMRTT@proton.me";
-    name = "0xMRTT"
+    name = "0xMRTT";
     gitthub = "0xMRTT";
     githubId = 105598867;
     matrix = "@0xmrtt:envs.net";
