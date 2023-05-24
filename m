From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Wed, 24 May 2023 17:43:55 +0000
Message-ID: <233858.patch.a33c726a6644@nixpkgs.nixlore.dev>
In-Reply-To: <233858@nixpkgs.nixlore.dev>
References: <233858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233858/commits/a33c726a6644a9b422cf28411ecff11ac4ac2ca9
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  20 +-
 .../gnome/extensions/extensionRenames.nix     |  14 +-
 .../desktops/gnome/extensions/extensions.json | 240 +++++++++---------
 3 files changed, 146 insertions(+), 128 deletions(-)

[nixlore: this patch is 2594979 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/a33c726a6644a9b422cf28411ecff11ac4ac2ca9.patch
