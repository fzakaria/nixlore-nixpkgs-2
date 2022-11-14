From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Mon, 14 Nov 2022 21:44:41 +0000
Message-ID: <201246.patch.ab8b9ca3de11@nixpkgs.nixlore.dev>
In-Reply-To: <201246@nixpkgs.nixlore.dev>
References: <201246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201246/commits/ab8b9ca3de11ce372f05256a43f334487cca7099
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |   4 +
 .../gnome/extensions/extensionRenames.nix     |   3 +
 .../desktops/gnome/extensions/extensions.json | 194 ++++++++++--------
 3 files changed, 110 insertions(+), 91 deletions(-)

[nixlore: this patch is 1804805 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/ab8b9ca3de11ce372f05256a43f334487cca7099.patch
