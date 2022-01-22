From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Sat, 22 Jan 2022 19:50:05 +0000
Message-ID: <156199.patch.6ac669cca904@nixpkgs.nixlore.dev>
In-Reply-To: <156199@nixpkgs.nixlore.dev>
References: <156199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156199/commits/6ac669cca9046874a4de925e5bca53b6dbeee773
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  16 ++
 .../gnome/extensions/extensionRenames.nix     |  20 ++-
 .../desktops/gnome/extensions/extensions.json | 148 ++++++++++--------
 3 files changed, 113 insertions(+), 71 deletions(-)

[nixlore: this patch is 1035744 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/6ac669cca9046874a4de925e5bca53b6dbeee773.patch
