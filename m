From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions: auto-update
Date: Sat, 30 Apr 2022 15:05:39 +0000
Message-ID: <171037.patch.b9418937ecc1@nixpkgs.nixlore.dev>
In-Reply-To: <171037@nixpkgs.nixlore.dev>
References: <171037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171037/commits/b9418937ecc1b37e546f58cf22145adf43bf75d6
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  20 ++
 .../gnome/extensions/extensionRenames.nix     |   9 +-
 .../desktops/gnome/extensions/extensions.json | 185 ++++++++++--------
 3 files changed, 125 insertions(+), 89 deletions(-)

[nixlore: this patch is 1460911 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/b9418937ecc1b37e546f58cf22145adf43bf75d6.patch
