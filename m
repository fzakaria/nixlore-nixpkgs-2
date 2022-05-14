From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Sat, 14 May 2022 22:29:10 +0000
Message-ID: <173068.patch.ad6f1a577e7a@nixpkgs.nixlore.dev>
In-Reply-To: <173068@nixpkgs.nixlore.dev>
References: <173068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173068/commits/ad6f1a577e7ab5501894df760f7c916069c404e0
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  20 +--
 .../gnome/extensions/extensionRenames.nix     |   6 +-
 .../desktops/gnome/extensions/extensions.json | 158 +++++++++---------
 3 files changed, 93 insertions(+), 91 deletions(-)

[nixlore: this patch is 1313911 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/ad6f1a577e7ab5501894df760f7c916069c404e0.patch
