From: "Vika" <vika@fireburn.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] maintainer-list.nix: replace @vikanezrimaya's PGP keys
Date: Thu, 13 Jul 2023 10:34:18 +0000
Message-ID: <243243.patch.75a465890e56@nixpkgs.nixlore.dev>
In-Reply-To: <243243@nixpkgs.nixlore.dev>
References: <243243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243243/commits/75a465890e56439f27b54f5cbfaf307fbf4d9eff
X-GitHub-Login: fomichevmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old fingerprint: B3C0 DA1A C18B 82E8 CA8B  B1D1 4F62 CD07 CE64 796A
New fingerprint: 5814 50EB 6E17 E715 7C63  E7F1 9879 8C3C 4D68 8D6D

This commit should be signed with the old key to prove its
authenticity. The key was not compromised, rather it is superceded.
---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 25f0a18edbc6..2b1df9ae0b31 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17262,7 +17262,7 @@
     githubId = 7953163;
     name = "Vika Shleina";
     keys = [{
-      fingerprint = "B3C0 DA1A C18B 82E8 CA8B  B1D1 4F62 CD07 CE64 796A";
+      fingerprint = "5814 50EB 6E17 E715 7C63  E7F1 9879 8C3C 4D68 8D6D";
     }];
   };
   vincentbernat = {
