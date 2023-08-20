From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] Update pkgs/README.md
Date: Sun, 20 Aug 2023 13:33:40 +0000
Message-ID: <250352.patch.2ec481efc7d0@nixpkgs.nixlore.dev>
In-Reply-To: <250352@nixpkgs.nixlore.dev>
References: <250352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250352/commits/2ec481efc7d08bae5986d37754220b26cb50500b
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index ebfcc0d7bd06..9ed2c1d83f2c 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -23,7 +23,7 @@ See the [CONTRIBUTING.md](../CONTRIBUTING.md) document for more general informat
 
 ## Quick Start to Adding a Package
 
-Each new package has a cost for the maintainers, Hydra and users downloading
+Each new package has a cost for the maintainers, Continuous Integration, caching servers and users downloading
 Nixpkgs. Before adding a new package, please consider the following questions:
 * Is the package ready for general use? For example, if the author(s) is/are working towards the first release, it is probably too early.
 * Does the project have a license?
