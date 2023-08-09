From: "Silvan Mosberger" <contact@infinisil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] CODEOWNERS: Remove non-existent file
Date: Wed, 09 Aug 2023 18:01:35 +0000
Message-ID: <248166.patch.0d4e8459aea2@nixpkgs.nixlore.dev>
In-Reply-To: <248166@nixpkgs.nixlore.dev>
References: <248166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248166/commits/0d4e8459aea27861560b5055ad08c706f4ee1d97
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was removed in f397309f4e6c7a219a7703b629f6a4e8d4e7a58b
---
 .github/CODEOWNERS | 2 --
 1 file changed, 2 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index c41cb02ba0a5..a5723c25be03 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -58,8 +58,6 @@
 /maintainers/scripts/db-to-md.sh @jtojnar @ryantm
 /maintainers/scripts/doc @jtojnar @ryantm
 
-/doc/build-aux/pandoc-filters @jtojnar
-
 # Contributor documentation
 /CONTRIBUTING.md @infinisil
 /.github/PULL_REQUEST_TEMPLATE.md
