From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] maintainers: add bobby285271 to cinnamon maintainer
Date: Sun, 16 Oct 2022 15:03:32 +0000
Message-ID: <196285.patch.20f0a287ee49@nixpkgs.nixlore.dev>
In-Reply-To: <196285@nixpkgs.nixlore.dev>
References: <196285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196285/commits/20f0a287ee494fd9c03d05607f193ca3fc7439d8
X-GitHub-Login: bobby285271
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
