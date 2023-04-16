From: "Michael Livshin" <repo@cmm.kakpryg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Sun, 16 Apr 2023 08:57:38 +0000
Message-ID: <226425.patch.b81ee0af8061@nixpkgs.nixlore.dev>
In-Reply-To: <226425@nixpkgs.nixlore.dev>
References: <226425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226425/commits/b81ee0af80614aff4a7cb07ad4bf13f4dc16e528
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  36 +-
 .../gnome/extensions/extensionRenames.nix     |   4 +
 .../desktops/gnome/extensions/extensions.json | 395 +++++++++---------
 3 files changed, 242 insertions(+), 193 deletions(-)

[nixlore: this patch is 3326938 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/b81ee0af80614aff4a7cb07ad4bf13f4dc16e528.patch
