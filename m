From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: Auto-update
Date: Sat, 02 Oct 2021 14:41:19 +0000
Message-ID: <140285.patch.f9d6a88874f3@nixpkgs.nixlore.dev>
In-Reply-To: <140285@nixpkgs.nixlore.dev>
References: <140285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140285/commits/f9d6a88874f336ac4ce40e4e220ade3df06cf027
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  16 ++
 .../gnome/extensions/extensionRenames.nix     |   6 +
 .../desktops/gnome/extensions/extensions.json | 247 ++++++++++--------
 3 files changed, 159 insertions(+), 110 deletions(-)

[nixlore: this patch is 1055314 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/f9d6a88874f336ac4ce40e4e220ade3df06cf027.patch
