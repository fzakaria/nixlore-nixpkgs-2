From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] team-list: add samuela to cuda team
Date: Tue, 16 May 2023 00:14:50 +0000
Message-ID: <232122.patch.2697ee02f101@nixpkgs.nixlore.dev>
In-Reply-To: <232122@nixpkgs.nixlore.dev>
References: <232122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232122/commits/2697ee02f101a5bef4d6e772d33ecf05cfaa5a35
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 58c940af97b2..b23b92c8b095 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -152,6 +152,7 @@ with lib.maintainers; {
   cuda = {
     members = [
       connorbaker
+      samuela
       SomeoneSerge
     ];
     scope = "Maintain CUDA-enabled packages";
