From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Wed, 25 Jan 2023 21:19:25 +0000
Message-ID: <212666.patch.3e8d593acd90@nixpkgs.nixlore.dev>
In-Reply-To: <212666@nixpkgs.nixlore.dev>
References: <212666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212666/commits/3e8d593acd909d85de80bd607ac8d15f20c7e8bb
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  16 +++
 .../gnome/extensions/extensionRenames.nix     |   4 +
 .../desktops/gnome/extensions/extensions.json | 107 ++++++++++--------
 3 files changed, 80 insertions(+), 47 deletions(-)

[nixlore: this patch is 1099313 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/3e8d593acd909d85de80bd607ac8d15f20c7e8bb.patch
