From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Sun, 30 Apr 2023 10:16:59 +0000
Message-ID: <229095.patch.a46b99d98526@nixpkgs.nixlore.dev>
In-Reply-To: <229095@nixpkgs.nixlore.dev>
References: <229095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229095/commits/a46b99d98526d52c843447eae47c19dc460b977f
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  19 +-
 .../gnome/extensions/extensionRenames.nix     |  15 +-
 .../desktops/gnome/extensions/extensions.json | 278 +++++++++---------
 3 files changed, 170 insertions(+), 142 deletions(-)

[nixlore: this patch is 2704183 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/a46b99d98526d52c843447eae47c19dc460b977f.patch
