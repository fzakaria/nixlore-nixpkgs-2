From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Tue, 07 Feb 2023 18:43:03 +0000
Message-ID: <215175.patch.dbb8adabcb33@nixpkgs.nixlore.dev>
In-Reply-To: <215175@nixpkgs.nixlore.dev>
References: <215175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215175/commits/dbb8adabcb33e57c6ffd8dc4a76b98f4491d513b
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json | 16 +++++
 .../gnome/extensions/extensionRenames.nix     | 22 +++++--
 .../desktops/gnome/extensions/extensions.json | 62 +++++++++++--------
 3 files changed, 69 insertions(+), 31 deletions(-)

[nixlore: this patch is 559949 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/dbb8adabcb33e57c6ffd8dc4a76b98f4491d513b.patch
