From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] Update pkgs/README.md
Date: Sun, 20 Aug 2023 13:33:44 +0000
Message-ID: <250352.patch.6177d9f82337@nixpkgs.nixlore.dev>
In-Reply-To: <250352@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352/commits/6177d9f82337a51e154bf19d67ca662f18b6c0a9
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index 916fffb25adb..39d5af3e26f7 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -30,7 +30,7 @@ Before adding a new package, please consider the following questions:
 * Is the package ready for general use? We don't want to include projects that are going to be abandoned immediately. In case of doubt, check with upstream.
 * Does the project have a license?
 * How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.
-* Are you going to maintain the package? You should care enough about the package to be willing to maintain it for at least one release life-cycle.
+* Are you willing to maintain the package? You should care enough about the package to be willing to keep it up and running for at least one complete Nixpkgs' release life-cycle.
 
 If any of these questions' answer is no, then you should probably not add the
 package.
