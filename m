From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: add bobby285271 to mate and xfce
Date: Tue, 16 May 2023 07:53:08 +0000
Message-ID: <232174.patch.bd91922dbc5a@nixpkgs.nixlore.dev>
In-Reply-To: <232174@nixpkgs.nixlore.dev>
References: <232174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232174/commits/bd91922dbc5acbd0d6dbd1235c7c621e9d7fdb57
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did the recent updates for MATE and Xfce
and am okay to be pinged when things go wrong.
---
 maintainers/team-list.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 58c940af97b2..f3d9037cd55a 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -522,6 +522,7 @@ with lib.maintainers; {
 
   mate = {
     members = [
+      bobby285271
       j03
       romildo
     ];
@@ -828,6 +829,7 @@ with lib.maintainers; {
 
   xfce = {
     members = [
+      bobby285271
       romildo
       muscaln
     ];
