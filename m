From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: Auto-update
Date: Wed, 09 Jun 2021 22:33:37 +0000
Message-ID: <126412.patch.f5cec70c8a07@nixpkgs.nixlore.dev>
In-Reply-To: <126412@nixpkgs.nixlore.dev>
References: <126412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126412/commits/f5cec70c8a075bd28d8893d498d9b6b018ad7680
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../desktops/gnome/extensions/collisions.json |  16 ++
 .../gnome/extensions/extensionRenames.nix     |   9 +
 .../desktops/gnome/extensions/extensions.json | 166 ++++++++++--------
 3 files changed, 121 insertions(+), 70 deletions(-)

[nixlore: this patch is 772854 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
diff --git a/pkgs/desktops/gnome/extensions/extensions.json b/pkgs/desktops/gnome/extensions/extensions.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/f5cec70c8a075bd28d8893d498d9b6b018ad7680.patch
