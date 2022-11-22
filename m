From: "Tom Fitzhenry" <tom@tom-fitzhenry.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] maintainers: add tomfitzhenry to mobile team
Date: Tue, 22 Nov 2022 09:35:41 +0000
Message-ID: <202325.patch.fde3ceb7e92b@nixpkgs.nixlore.dev>
In-Reply-To: <202325@nixpkgs.nixlore.dev>
References: <202325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202325/commits/fde3ceb7e92b3d4defd731fd322ebf27d9a7e484
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index da3e202b76e4..3550639e11a0 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -468,6 +468,7 @@ with lib.maintainers; {
   mobile = {
     members = [
       samueldr
+      tomfitzhenry
     ];
     scope = "Maintain Mobile NixOS.";
     shortName = "Mobile";
