From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/43] hackage2nix: update list of broken builds
Date: Wed, 12 Aug 2020 15:54:10 +0000
Message-ID: <95262.patch.ac204ecef4e1@nixpkgs.nixlore.dev>
In-Reply-To: <95262@nixpkgs.nixlore.dev>
References: <95262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95262/commits/ac204ecef4e1bdb243a39bb97958e35392197ff8
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix.yaml            | 30 -------------------
 1 file changed, 30 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 5d56b3414fce..61b997cd854a 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -5318,36 +5318,6 @@ broken-packages:
   - ghclive
   - ghcprofview
   - ght
-  - gi-cairo-again
-  - gi-dbusmenugtk3
-  - gi-gdk
-  - gi-gdkx11
-  - gi-ggit
-  - gi-girepository
-  - gi-graphene
-  - gi-gsk
-  - gi-gst
-  - gi-gstaudio
-  - gi-gstbase
-  - gi-gstpbutils
-  - gi-gsttag
-  - gi-gstvideo
-  - gi-gtk
-  - gi-gtk-declarative
-  - gi-gtk-declarative-app-simple
-  - gi-gtk-hs
-  - gi-gtkosxapplication
-  - gi-gtksource
-  - gi-handy
-  - gi-ibus
-  - gi-notify
-  - gi-ostree
-  - gi-pango
-  - gi-pangocairo
-  - gi-poppler
-  - gi-secret
-  - gi-vte
-  - gi-wnck
   - giak
   - Gifcurry
   - ginsu
