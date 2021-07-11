From: "Martin Milata" <martin@martinmilata.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/teams: remove mmilata from jitsi
Date: Sun, 11 Jul 2021 23:43:40 +0000
Message-ID: <129979.patch.ea49e9dc0197@nixpkgs.nixlore.dev>
In-Reply-To: <129979@nixpkgs.nixlore.dev>
References: <129979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129979/commits/ea49e9dc0197466aa6efb81a3e94999a08c620e6
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index ab42a99486aa..939cf159212f 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -133,7 +133,6 @@ with lib.maintainers; {
 
   jitsi = {
     members = [
-      mmilata
       petabyteboy
       ryantm
       yuka
