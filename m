From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] maintainers/teams: remove pacien from the matrix team
Date: Fri, 18 Jun 2021 09:44:27 +0000
Message-ID: <127330.patch.1d3122f3fc46@nixpkgs.nixlore.dev>
In-Reply-To: <127330@nixpkgs.nixlore.dev>
References: <127330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127330/commits/1d3122f3fc46fa0ed7a4754e5937c4cc00a05a1f
X-GitHub-Login: jiphex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer to focus only on the individual packages which I know.

(cherry picked from commit b24cc395ccf892827585d32246b4902bd9379113)
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 1d8a920efcb2..a0bbc4d43837 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -145,7 +145,6 @@ with lib.maintainers; {
   matrix = {
     members = [
       ma27
-      pacien
       fadenb
       mguentner
       ekleog
