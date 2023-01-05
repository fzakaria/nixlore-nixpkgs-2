From: "Michael Livshin" <repo@cmm.kakpryg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Thu, 05 Jan 2023 19:06:35 +0000
Message-ID: <209200.patch.6260b69b747a@nixpkgs.nixlore.dev>
In-Reply-To: <209200@nixpkgs.nixlore.dev>
References: <209200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209200/commits/6260b69b747a50b29310ad2fce603d5c4873df31
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  12 +
 .../gnome/extensions/extensionRenames.nix     |   6 +-
 .../desktops/gnome/extensions/extensions.json | 254 ++++++++++--------
 3 files changed, 151 insertions(+), 121 deletions(-)

[nixlore: this patch is 2300634 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/6260b69b747a50b29310ad2fce603d5c4873df31.patch
