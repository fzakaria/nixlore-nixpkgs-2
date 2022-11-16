From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] maintainers: add abueide to chia team
Date: Wed, 16 Nov 2022 19:48:42 +0000
Message-ID: <201542.patch.ce343995b42e@nixpkgs.nixlore.dev>
In-Reply-To: <201542@nixpkgs.nixlore.dev>
References: <201542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201542/commits/ce343995b42edc2dada644ae5430ac44330b2fe9
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index da3e202b76e4..99c3685ac883 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -128,6 +128,7 @@ with lib.maintainers; {
 
   chia = {
     members = [
+      abueide
       lourkeur
     ];
     scope = "Maintain the Chia blockchain and its dependencies";
