From: =?utf-8?q?Christian_H=C3=B6ppner?= <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update maintainers/team-list.nix
Date: Mon, 10 May 2021 14:38:49 +0000
Message-ID: <122458.patch.648eada1c313@nixpkgs.nixlore.dev>
In-Reply-To: <122458@nixpkgs.nixlore.dev>
References: <122458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122458/commits/648eada1c313aa4320cb5d07807f6e6dcfa55d65
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 maintainers/team-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 3ec9ad71a827..39329e582d7a 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -180,7 +180,7 @@ with lib.maintainers; {
   };
 
   serokell = {
-    # Verify additions by checking commit signature from an already existing member of the team.
+    # Verify additions by approval of an already existing member of the team.
     members = [
       balsoft
       mkaito
