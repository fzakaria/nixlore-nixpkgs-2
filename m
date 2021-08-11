From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/cd-dvd/unetbootin/default.nix
Date: Wed, 11 Aug 2021 15:38:17 +0000
Message-ID: <133520.patch.21a2b328440b@nixpkgs.nixlore.dev>
In-Reply-To: <133520@nixpkgs.nixlore.dev>
References: <133520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133520/commits/21a2b328440b71356cc60d2b38567efa4d57c232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/cd-dvd/unetbootin/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/cd-dvd/unetbootin/default.nix b/pkgs/tools/cd-dvd/unetbootin/default.nix
index 8452c0b091f0..88fab512b0b8 100644
--- a/pkgs/tools/cd-dvd/unetbootin/default.nix
+++ b/pkgs/tools/cd-dvd/unetbootin/default.nix
@@ -2,7 +2,6 @@
 , stdenv
 , coreutils
 , fetchFromGitHub
-, libsForQt5
 , mtools
 , p7zip
 , wrapQtAppsHook
