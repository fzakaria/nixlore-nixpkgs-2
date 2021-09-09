From: "Bill Ewanick" <bill@ewanick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] lemmy-ui: init at 0.12.2
Date: Thu, 09 Sep 2021 14:35:52 +0000
Message-ID: <137186.patch.33e30169c5d2@nixpkgs.nixlore.dev>
In-Reply-To: <137186@nixpkgs.nixlore.dev>
References: <137186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137186/commits/33e30169c5d277484008a7e62379c09779c5213d
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/lemmy/package.json |  113 +
 pkgs/servers/web-apps/lemmy/ui.nix       |   74 +
 pkgs/servers/web-apps/lemmy/yarn.nix     | 9221 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |    2 +
 4 files changed, 9410 insertions(+)
 create mode 100644 pkgs/servers/web-apps/lemmy/package.json
 create mode 100644 pkgs/servers/web-apps/lemmy/ui.nix
 create mode 100644 pkgs/servers/web-apps/lemmy/yarn.nix

[nixlore: this patch is 369637 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/lemmy/package.json b/pkgs/servers/web-apps/lemmy/package.json
diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
diff --git a/pkgs/servers/web-apps/lemmy/yarn.nix b/pkgs/servers/web-apps/lemmy/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/33e30169c5d277484008a7e62379c09779c5213d.patch
