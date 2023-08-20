From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] Update pkgs/README.md
Date: Sun, 20 Aug 2023 13:33:48 +0000
Message-ID: <250352.patch.8c196074ec11@nixpkgs.nixlore.dev>
In-Reply-To: <250352@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352/commits/8c196074ec119cda4cbd36ebe031e5fcd8046f6f
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/README.md | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index cd51b50bd87f..585783e0fcc8 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -32,8 +32,7 @@ Before adding a new package, please consider the following questions:
 * How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.
 * Are you willing to maintain the package? You should care enough about the package to be willing to keep it up and running for at least one complete Nixpkgs' release life-cycle.
 
-If any of these questions' answer is no, then you should probably not add the
-package.
+If any of these questions' answer is no, then you should probably not add the package.
 
 This is section describes a general framework of understanding and exceptions might apply.
 
