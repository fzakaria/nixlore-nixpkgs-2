From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: auto-update
Date: Fri, 03 Mar 2023 21:52:01 +0000
Message-ID: <219415.patch.b7b7c43d5a95@nixpkgs.nixlore.dev>
In-Reply-To: <219415@nixpkgs.nixlore.dev>
References: <219415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219415/commits/b7b7c43d5a9575201173cdf38659e4afc23cdaac
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json | 20 +++++
 .../gnome/extensions/extensionRenames.nix     |  3 +
 .../desktops/gnome/extensions/extensions.json | 73 ++++++++++---------
 3 files changed, 62 insertions(+), 34 deletions(-)

[nixlore: this patch is 828792 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/b7b7c43d5a9575201173cdf38659e4afc23cdaac.patch
