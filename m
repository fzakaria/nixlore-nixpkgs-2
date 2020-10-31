From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <kpg@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] oops, remove duplicate
Date: Sat, 31 Oct 2020 11:39:09 +0000
Message-ID: <102221.patch.13918ff57185@nixpkgs.nixlore.dev>
In-Reply-To: <102221@nixpkgs.nixlore.dev>
References: <102221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102221/commits/13918ff57185d8af0a1721f67c9e4a7f7b28dd65
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a7e0a95dfa6d..f05bdf75a07d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -380,7 +380,6 @@
   ./services/desktops/zeitgeist.nix
   ./services/development/bloop.nix
   ./services/development/blackfire.nix
-  ./services/development/fossil-server.nix
   ./services/development/distccd.nix
   ./services/development/fossil-server.nix
   ./services/development/hoogle.nix
