From: "Bill Ewanick" <bill@ewanick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] lemmy-ui: init at 0.12.2
Date: Thu, 22 Apr 2021 19:51:00 +0000
Message-ID: <120259.patch.62f24d0c5711@nixpkgs.nixlore.dev>
In-Reply-To: <120259@nixpkgs.nixlore.dev>
References: <120259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120259/commits/62f24d0c5711c44307912e8e4df62d430b8b6b98
X-GitHub-Login: hjones2199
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

The whole patch: https://github.com/NixOS/nixpkgs/commit/62f24d0c5711c44307912e8e4df62d430b8b6b98.patch
