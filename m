From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Sat, 11 Mar 2023 21:32:22 +0000
Message-ID: <220740.patch.9fcd39a8ccaa@nixpkgs.nixlore.dev>
In-Reply-To: <220740@nixpkgs.nixlore.dev>
References: <220740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220740/commits/9fcd39a8ccaa339e0a1fa73369711018e56749f2
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  4 ++
 .../gnome/extensions/extensionRenames.nix     |  3 +
 .../desktops/gnome/extensions/extensions.json | 57 ++++++++++---------
 3 files changed, 37 insertions(+), 27 deletions(-)

[nixlore: this patch is 758929 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/9fcd39a8ccaa339e0a1fa73369711018e56749f2.patch
