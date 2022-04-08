From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Fri, 08 Apr 2022 22:22:10 +0000
Message-ID: <167933.patch.dc3588000840@nixpkgs.nixlore.dev>
In-Reply-To: <167933@nixpkgs.nixlore.dev>
References: <167933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167933/commits/dc358800084097ea2bba6e880801d6ef7932ba75
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  12 +
 .../gnome/extensions/extensionRenames.nix     |  18 +-
 .../desktops/gnome/extensions/extensions.json | 220 +++++++++---------
 3 files changed, 136 insertions(+), 114 deletions(-)

[nixlore: this patch is 1609450 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/dc358800084097ea2bba6e880801d6ef7932ba75.patch
