From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/teams: remove pacien from the matrix team
Date: Sun, 06 Jun 2021 15:53:23 +0000
Message-ID: <125967.patch.1d3122f3fc46@nixpkgs.nixlore.dev>
In-Reply-To: <125967@nixpkgs.nixlore.dev>
References: <125967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125967/commits/1d3122f3fc46fa0ed7a4754e5937c4cc00a05a1f
X-GitHub-Login: github-actions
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
