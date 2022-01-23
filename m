From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add `drupol` to the list of PHP maintainers.
Date: Sun, 23 Jan 2022 11:06:22 +0000
Message-ID: <156295.patch.51f40c792bdf@nixpkgs.nixlore.dev>
In-Reply-To: <156295@nixpkgs.nixlore.dev>
References: <156295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156295/commits/51f40c792bdf57c6859e11a8077cbf6e76503b70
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
