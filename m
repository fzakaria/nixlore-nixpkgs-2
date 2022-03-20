From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions: add GNOME 42 extensions
Date: Sun, 20 Mar 2022 16:57:19 +0000
Message-ID: <164993.patch.b8229f288c7e@nixpkgs.nixlore.dev>
In-Reply-To: <164993@nixpkgs.nixlore.dev>
References: <164993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164993/commits/b8229f288c7eabe6014849d5828d54d03f3a14a6
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   3 +-
 pkgs/desktops/gnome/extensions/default.nix    |   1 +
 .../desktops/gnome/extensions/extensions.json | 246 +++++++++---------
 .../gnome/extensions/update-extensions.py     |   1 +
 pkgs/top-level/all-packages.nix               |   1 +
 5 files changed, 128 insertions(+), 124 deletions(-)

[nixlore: this patch is 1699623 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b8229f288c7eabe6014849d5828d54d03f3a14a6.patch
