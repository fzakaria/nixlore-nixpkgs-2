From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/switcheroo-control: added to modules-list.nix
Date: Sat, 13 Feb 2021 22:23:13 +0000
Message-ID: <113052.patch.1ea6f7a14750@nixpkgs.nixlore.dev>
In-Reply-To: <113052@nixpkgs.nixlore.dev>
References: <113052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113052/commits/1ea6f7a14750c5e44b036761bcb9c23c9ed7b2f0
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5242ac053577..c7e83a95de83 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -80,6 +80,7 @@
   ./hardware/video/displaylink.nix
   ./hardware/video/hidpi.nix
   ./hardware/video/nvidia.nix
+  ./hardware/video/switcheroo-control.nix
   ./hardware/video/uvcvideo/default.nix
   ./hardware/video/webcam/facetimehd.nix
   ./hardware/xpadneo.nix
