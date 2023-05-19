From: "Rebecca Turner" <rbt@sent.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/57] Rename Mercury team
Date: Fri, 19 May 2023 23:46:52 +0000
Message-ID: <232914.patch.77b857ffc9c5@nixpkgs.nixlore.dev>
In-Reply-To: <232914@nixpkgs.nixlore.dev>
References: <232914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232914/commits/77b857ffc9c597c7523dfd6588cd14e9b801f064
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: sternenseemann <sternenseemann@systemli.org>
---
 maintainers/team-list.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 32f506ffc2ca..14683ec60182 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -561,8 +561,8 @@ with lib.maintainers; {
       _9999years
       Gabriella439
     ];
-    scope = "mercury.com engineers working on Haskell.";
-    shortName = "Mercury";
+    scope = "Group registry for packages maintained by Mercury";
+    shortName = "Mercury Employees";
   };
 
   mobile = {
