From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] maintainers: add mindavi to mobile team
Date: Tue, 22 Nov 2022 09:35:42 +0000
Message-ID: <202325.patch.9c6d867794a8@nixpkgs.nixlore.dev>
In-Reply-To: <202325@nixpkgs.nixlore.dev>
References: <202325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202325/commits/9c6d867794a81afd09f79d09cd7c59034d73e2db
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 3550639e11a0..5f16ac8f9af2 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -467,6 +467,7 @@ with lib.maintainers; {
 
   mobile = {
     members = [
+      mindavi
       samueldr
       tomfitzhenry
     ];
