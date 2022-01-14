From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add `drupol` to the list of PHP maintainers.
Date: Fri, 14 Jan 2022 14:08:53 +0000
Message-ID: <155012.patch.bb25d24527e9@nixpkgs.nixlore.dev>
In-Reply-To: <155012@nixpkgs.nixlore.dev>
References: <155012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155012/commits/bb25d24527e9c796fa0780225a0fbb95aa8a1e99
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 0743c80ec4f6..6f21c990b509 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -229,6 +229,7 @@ with lib.maintainers; {
   php = {
     members = [
       aanderse
+      drupol
       etu
       globin
       ma27
