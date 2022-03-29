From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Tue, 29 Mar 2022 22:32:24 +0000
Message-ID: <166327.patch.b9c5ad1c0632@nixpkgs.nixlore.dev>
In-Reply-To: <166327@nixpkgs.nixlore.dev>
References: <166327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166327/commits/b9c5ad1c06328e058ca80bc2cb9884f37cbef564
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  11 +-
 .../gnome/extensions/extensionRenames.nix     |  22 +--
 .../desktops/gnome/extensions/extensions.json | 165 +++++++++---------
 3 files changed, 109 insertions(+), 89 deletions(-)

[nixlore: this patch is 1252218 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/b9c5ad1c06328e058ca80bc2cb9884f37cbef564.patch
