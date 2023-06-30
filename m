From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers.openstack: remove emilytrau
Date: Fri, 30 Jun 2023 23:55:34 +0000
Message-ID: <240824.patch.8e8cd4ef411b@nixpkgs.nixlore.dev>
In-Reply-To: <240824@nixpkgs.nixlore.dev>
References: <240824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240824/commits/8e8cd4ef411b22d9f1efaffea9fddab20622861b
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 249d39ef2fde..ceb7989ed14e 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -632,7 +632,6 @@ with lib.maintainers; {
 
   openstack = {
     members = [
-      emilytrau
       SuperSandro2000
     ];
     scope = "Maintain the ecosystem around OpenStack";
