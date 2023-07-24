From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/42] CONTRIBUTING.md: Remove duplicated section
Date: Mon, 24 Jul 2023 21:20:20 +0000
Message-ID: <245243.patch.2f345d070bf6@nixpkgs.nixlore.dev>
In-Reply-To: <245243@nixpkgs.nixlore.dev>
References: <245243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245243/commits/2f345d070bf64051884867f3f3087932638c999c
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How to force push to PR's is already explained in the
"How to propose a change" section at the beginning
---
 CONTRIBUTING.md | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 5f4cb6d07df6..2d4829e2cede 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -347,13 +347,6 @@ for review, which allows you to sidestep this issue.
 This is not a bulletproof method though, as OfBorg still does review requests even on draft PRs.
 ```
 
-### Hotfixing pull requests
-
-- Make the appropriate changes in you branch.
-- Don’t create additional commits, do
-  - `git rebase -i`
-  - `git push --force` to your branch.
-
 ## Reviewing contributions
 
 > **Warning**
