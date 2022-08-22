From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] maintainers: add bobby285271 to cinnamon maintainer
Date: Mon, 22 Aug 2022 11:54:10 +0000
Message-ID: <187856.patch.957b36c74f45@nixpkgs.nixlore.dev>
In-Reply-To: <187856@nixpkgs.nixlore.dev>
References: <187856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187856/commits/957b36c74f45d7430337b95282be9d27f1a9af27
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 86d297730ce3..13936b4fd5a5 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -107,6 +107,7 @@ with lib.maintainers; {
 
   cinnamon = {
     members = [
+      bobby285271
       mkg20001
     ];
     scope = "Maintain Cinnamon desktop environment and applications made by the LinuxMint team.";
