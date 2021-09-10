From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers.openstack: fix typo in members
Date: Fri, 10 Sep 2021 16:57:56 +0000
Message-ID: <137299.patch.cb2023cde047@nixpkgs.nixlore.dev>
In-Reply-To: <137299@nixpkgs.nixlore.dev>
References: <137299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137299/commits/cb2023cde0474b2b243406f674ae8c7d306f2d6e
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index e80e5d53d614..391f401306e9 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -179,7 +179,7 @@ with lib.maintainers; {
   };
 
   openstack = {
-    memebers = [
+    members = [
       angustrau
       superherointj
       supersandro2000
