From: "Manu [tennox]" <tennox+git@txlab.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Wed, 07 Jun 2023 20:15:02 +0000
Message-ID: <236514.patch.d22b35a34860@nixpkgs.nixlore.dev>
In-Reply-To: <236514@nixpkgs.nixlore.dev>
References: <236514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236514/commits/d22b35a34860baa79fdec92e136b36d0b0fb5cae
X-GitHub-Login: tennox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   4 +
 .../gnome/extensions/extensionRenames.nix     |  15 ++-
 .../desktops/gnome/extensions/extensions.json | 109 +++++++++---------
 3 files changed, 69 insertions(+), 59 deletions(-)

[nixlore: this patch is 1359028 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/d22b35a34860baa79fdec92e136b36d0b0fb5cae.patch
