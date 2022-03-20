From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnomeExtensions: auto-update
Date: Sun, 20 Mar 2022 16:57:18 +0000
Message-ID: <164993.patch.70f65b1ba802@nixpkgs.nixlore.dev>
In-Reply-To: <164993@nixpkgs.nixlore.dev>
References: <164993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164993/commits/70f65b1ba802a4f2cd3177df839421de4c560628
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   8 ++
 .../gnome/extensions/extensionRenames.nix     |   3 +
 .../desktops/gnome/extensions/extensions.json | 122 ++++++++++--------
 3 files changed, 77 insertions(+), 56 deletions(-)

[nixlore: this patch is 913106 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/70f65b1ba802a4f2cd3177df839421de4c560628.patch
