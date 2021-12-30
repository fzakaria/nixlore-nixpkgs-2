From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Thu, 30 Dec 2021 15:12:59 +0000
Message-ID: <152724.patch.c318bf2ed8ef@nixpkgs.nixlore.dev>
In-Reply-To: <152724@nixpkgs.nixlore.dev>
References: <152724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152724/commits/c318bf2ed8ef3c87dec219a277b9162375c3ba20
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   4 +
 .../gnome/extensions/extensionRenames.nix     |   6 +-
 .../desktops/gnome/extensions/extensions.json | 135 ++++++++++--------
 3 files changed, 83 insertions(+), 62 deletions(-)

[nixlore: this patch is 805780 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/c318bf2ed8ef3c87dec219a277b9162375c3ba20.patch
