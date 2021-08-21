From: "piegames" <git@piegames.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: Auto-update
Date: Sat, 21 Aug 2021 11:09:56 +0000
Message-ID: <135066.patch.ccb353897142@nixpkgs.nixlore.dev>
In-Reply-To: <135066@nixpkgs.nixlore.dev>
References: <135066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135066/commits/ccb3538971421eb4d6a1166e833487975c0f26f0
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  33 ++
 .../gnome/extensions/extensionRenames.nix     |  17 +-
 .../desktops/gnome/extensions/extensions.json | 375 +++++++++++-------
 3 files changed, 276 insertions(+), 149 deletions(-)

[nixlore: this patch is 1219775 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/ccb3538971421eb4d6a1166e833487975c0f26f0.patch
