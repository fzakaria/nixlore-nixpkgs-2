From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] maintainers/teams: remove pacien from the matrix team
Date: Sat, 05 Jun 2021 13:21:31 +0000
Message-ID: <125795.patch.b24cc395ccf8@nixpkgs.nixlore.dev>
In-Reply-To: <125795@nixpkgs.nixlore.dev>
References: <125795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125795/commits/b24cc395ccf892827585d32246b4902bd9379113
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer to focus only on the individual packages which I know.
---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index ab05ab7a5b23..3e6843f0e573 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -155,7 +155,6 @@ with lib.maintainers; {
   matrix = {
     members = [
       ma27
-      pacien
       fadenb
       mguentner
       ekleog
