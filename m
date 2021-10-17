From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnomeExtensions: auto-update
Date: Sun, 17 Oct 2021 22:56:59 +0000
Message-ID: <142037.patch.9cb9b011ac58@nixpkgs.nixlore.dev>
In-Reply-To: <142037@nixpkgs.nixlore.dev>
References: <142037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142037/commits/9cb9b011ac5843e7b8479dd477112b0c51d250e2
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  4 +
 .../gnome/extensions/extensionRenames.nix     |  2 +
 .../desktops/gnome/extensions/extensions.json | 91 +++++++++++--------
 3 files changed, 57 insertions(+), 40 deletions(-)

[nixlore: this patch is 531549 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/9cb9b011ac5843e7b8479dd477112b0c51d250e2.patch
