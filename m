From: "Jonas Chevalier" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Update maintainers/README.md
Date: Sun, 20 Aug 2023 12:59:11 +0000
Message-ID: <250344.patch.9025fb6a089d@nixpkgs.nixlore.dev>
In-Reply-To: <250344@nixpkgs.nixlore.dev>
References: <250344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250344/commits/9025fb6a089d6e118438f44f636f217d04defef5
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin.gagarin@tweag.io>
---
 maintainers/README.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/README.md b/maintainers/README.md
index 14ec6801f432..8965e09e673a 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -23,7 +23,7 @@ for the maintainers to provide feedback.
 
 For critical packages, this convention needs to be negociated with the
 maintainer. A critical package is one that causes mass-rebuild, or where an
-author is listed in the CODEOWNERS file.
+author is listed in the [`CODEOWNERS`](../.github/CODEOWNERS) file.
 
 In case of critical security updates, the [security team](https://nixos.org/community/teams/security) might override these
 heuristics in order to get the fixes in as fast as possible.
