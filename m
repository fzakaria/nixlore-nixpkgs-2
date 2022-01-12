From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/desktops/lumina/lumina/default.nix
Date: Wed, 12 Jan 2022 13:18:27 +0000
Message-ID: <154757.patch.ca788f07734f@nixpkgs.nixlore.dev>
In-Reply-To: <154757@nixpkgs.nixlore.dev>
References: <154757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154757/commits/ca788f07734fea6d64fba5ee2a4251987f3a779e
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/desktops/lumina/lumina/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/lumina/lumina/default.nix b/pkgs/desktops/lumina/lumina/default.nix
index c4c208a2c020..23d472b3f968 100644
--- a/pkgs/desktops/lumina/lumina/default.nix
+++ b/pkgs/desktops/lumina/lumina/default.nix
@@ -47,7 +47,6 @@ mkDerivation rec {
     acpi
     alsa-utils
     brightnessctl
-    coreutils
     dbus
     fluxbox # window manager for Lumina DE
     hicolor-icon-theme
