From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: Update for GNOME 43
Date: Sun, 25 Sep 2022 18:53:47 +0000
Message-ID: <192929.patch.73e71f2ef9ba@nixpkgs.nixlore.dev>
In-Reply-To: <192929@nixpkgs.nixlore.dev>
References: <192929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192929/commits/73e71f2ef9ba1cd1ccf4d0cea2009818d41dab89
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  10 +
 pkgs/desktops/gnome/extensions/default.nix    |   4 +-
 .../gnome/extensions/extensionRenames.nix     |  16 +-
 .../desktops/gnome/extensions/extensions.json | 359 ++++++++++--------
 .../gnome/extensions/update-extensions.py     |   1 +
 5 files changed, 217 insertions(+), 173 deletions(-)

[nixlore: this patch is 2644319 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py

The whole patch: https://github.com/NixOS/nixpkgs/commit/73e71f2ef9ba1cd1ccf4d0cea2009818d41dab89.patch
