From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] Update pkgs/README.md
Date: Sun, 20 Aug 2023 13:33:50 +0000
Message-ID: <250352.patch.34a465b74255@nixpkgs.nixlore.dev>
In-Reply-To: <250352@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352/commits/34a465b742550989ea20e3ab99dfb9a2ecced28d
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ryan Lahfa <masterancpp@gmail.com>
---
 pkgs/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index b5505e0b4070..2f486dc7a992 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -27,7 +27,7 @@ We welcome new contributors of new packages to Nixpkgs, arguably the greatest so
 
 Before adding a new package, please consider the following questions:
 
-* Is the package ready for general use? We don't want to include projects that are too imature or are going to be abandoned immediately. In case of doubt, check with upstream.
+* Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.
 * Does the project have a clear license statement? Remember that softwares are unfree by default (all rights reserved), and merely providing access to the source code does not imply its redistribution. In case of doubt, ask upstream.
 * How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.
 * Are you willing to maintain the package? You should care enough about the package to be willing to keep it up and running for at least one complete Nixpkgs' release life-cycle.
