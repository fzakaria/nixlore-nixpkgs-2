From: "Tejas Agarwal" <tejasagarwalbly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix githubId integer
Date: Wed, 07 Jul 2021 12:45:45 +0000
Message-ID: <129535.patch.98db6a572d3e@nixpkgs.nixlore.dev>
In-Reply-To: <129535@nixpkgs.nixlore.dev>
References: <129535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129535/commits/98db6a572d3e68228d758472e99ba8a19b615d91
X-GitHub-Login: tejasag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c4b2f6a471ce..d90f605880f2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12040,6 +12040,6 @@
     name = "Tejas Agarwal";
     email = "tejas.agarwal.bly@gmail.com";
     github = "tejasag";
-    githubId = "67542663";
+    githubId = 67542663;
   };
 }
