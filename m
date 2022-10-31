From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] maintainers: add bobby285271 to cinnamon maintainer
Date: Mon, 31 Oct 2022 18:00:16 +0000
Message-ID: <198814.patch.20f0a287ee49@nixpkgs.nixlore.dev>
In-Reply-To: <198814@nixpkgs.nixlore.dev>
References: <198814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198814/commits/20f0a287ee494fd9c03d05607f193ca3fc7439d8
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 957b36c74f45d7430337b95282be9d27f1a9af27)
---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 6c43cc877df8..01375947425b 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -93,6 +93,7 @@ with lib.maintainers; {
 
   cinnamon = {
     members = [
+      bobby285271
       mkg20001
     ];
     scope = "Maintain Cinnamon desktop environment and applications made by the LinuxMint team.";
