From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] iosevka: 15.5.0 -> 15.5.2
Date: Thu, 30 Jun 2022 05:59:15 +0000
Message-ID: <179672.patch.3d07a3f961e2@nixpkgs.nixlore.dev>
In-Reply-To: <179672@nixpkgs.nixlore.dev>
References: <179672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179672/commits/3d07a3f961e28b340ab430ee6f68a348fcdaebd6
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires an update of node-packages.nix.
---
 pkgs/development/node-packages/node-packages.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index 5f8ddcfd0966..54068fa5c2c6 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -175,7 +175,7 @@
 , "insect"
 , "intelephense"
 , "ionic"
-, {"iosevka": "https://github.com/be5invis/Iosevka/archive/v15.5.0.tar.gz"}
+, {"iosevka": "https://github.com/be5invis/Iosevka/archive/v15.5.2.tar.gz"}
 , "jake"
 , "javascript-typescript-langserver"
 , "joplin"
