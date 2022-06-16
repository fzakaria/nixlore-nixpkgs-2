From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Thu, 16 Jun 2022 19:20:20 +0000
Message-ID: <177916.patch.3e17f00d88b3@nixpkgs.nixlore.dev>
In-Reply-To: <177916@nixpkgs.nixlore.dev>
References: <177916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177916/commits/3e17f00d88b38bca56e14842730237bd3c8ac95e
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   8 ++
 .../gnome/extensions/extensionRenames.nix     |   6 +-
 .../desktops/gnome/extensions/extensions.json | 108 ++++++++++--------
 3 files changed, 70 insertions(+), 52 deletions(-)

[nixlore: this patch is 973464 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/3e17f00d88b38bca56e14842730237bd3c8ac95e.patch
