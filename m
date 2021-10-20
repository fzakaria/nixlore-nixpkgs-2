From: "Armin Rothfuss" <35229674+r3dl3g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] Update pkgs/applications/editors/eclipse/plugins.nix
Date: Wed, 20 Oct 2021 19:44:51 +0000
Message-ID: <142407.patch.da41bcd74b4a@nixpkgs.nixlore.dev>
In-Reply-To: <142407@nixpkgs.nixlore.dev>
References: <142407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142407/commits/da41bcd74b4acb105b1d6831a64488cad88f9c7c
X-GitHub-Login: r3dl3g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove empty line

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/editors/eclipse/plugins.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
index 0d5999e7ad53..619f7ecd3750 100644
--- a/pkgs/applications/editors/eclipse/plugins.nix
+++ b/pkgs/applications/editors/eclipse/plugins.nix
@@ -726,5 +726,4 @@ rec {
       platforms = platforms.all;
     };
   };
-
 }
