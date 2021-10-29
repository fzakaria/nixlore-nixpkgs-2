From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Fri, 29 Oct 2021 14:14:43 +0000
Message-ID: <143667.patch.016731896129@nixpkgs.nixlore.dev>
In-Reply-To: <143667@nixpkgs.nixlore.dev>
References: <143667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143667/commits/0167318961290b560c1454dfc0f0261d216b938a
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  4 +
 .../gnome/extensions/extensionRenames.nix     |  6 +-
 .../desktops/gnome/extensions/extensions.json | 96 ++++++++++---------
 3 files changed, 60 insertions(+), 46 deletions(-)

[nixlore: this patch is 623042 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/0167318961290b560c1454dfc0f0261d216b938a.patch
