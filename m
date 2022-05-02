From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: use latest node2nix
Date: Mon, 02 May 2022 04:48:03 +0000
Message-ID: <171195.patch.91bbd5677d62@nixpkgs.nixlore.dev>
In-Reply-To: <171195@nixpkgs.nixlore.dev>
References: <171195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171195/commits/91bbd5677d62d409eed0d7aade97761c36affe81
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/node-packages/composition.nix |    2 +-
 pkgs/development/node-packages/default.nix    |   44 +-
 pkgs/development/node-packages/node-env.nix   |   32 +-
 .../node-packages/node-packages.json          |    3 +-
 .../node-packages/node-packages.nix           | 6980 ++++++++---------
 5 files changed, 3309 insertions(+), 3752 deletions(-)

[nixlore: this patch is 650490 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/91bbd5677d62d409eed0d7aade97761c36affe81.patch
