From: "0xMRTT" <0xMRTT@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] schemes: remove vala dep
Date: Sat, 22 Apr 2023 23:33:44 +0000
Message-ID: <227706.patch.219aa4852da2@nixpkgs.nixlore.dev>
In-Reply-To: <227706@nixpkgs.nixlore.dev>
References: <227706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227706/commits/219aa4852da27d88ecfb59f7295d0571c98999cd
X-GitHub-Login: 0xMRTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/schemes/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/schemes/default.nix b/pkgs/applications/misc/schemes/default.nix
index 8f7b37ac0547..e252de32fb12 100644
--- a/pkgs/applications/misc/schemes/default.nix
+++ b/pkgs/applications/misc/schemes/default.nix
@@ -4,7 +4,6 @@
 , meson
 , ninja
 , pkg-config
-, vala
 , gtk4
 , libgee
 , libadwaita
