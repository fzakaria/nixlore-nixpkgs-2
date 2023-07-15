From: "Elliot" <hack00mind@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2raya: 2.0.2 -> 2.0.5
Date: Sat, 15 Jul 2023 09:28:46 +0000
Message-ID: <243617.patch.b2a78a21ecef@nixpkgs.nixlore.dev>
In-Reply-To: <243617@nixpkgs.nixlore.dev>
References: <243617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243617/commits/b2a78a21ecef72efa0b58d8398a940ee3ae0cb42
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/v2raya/default.nix  |    28 +-
 pkgs/tools/networking/v2raya/package.json |    31 +-
 pkgs/tools/networking/v2raya/yarn.lock    |  9381 ------------------
 pkgs/tools/networking/v2raya/yarn.nix     | 10101 --------------------
 4 files changed, 37 insertions(+), 19504 deletions(-)
 delete mode 100644 pkgs/tools/networking/v2raya/yarn.lock
 delete mode 100644 pkgs/tools/networking/v2raya/yarn.nix

[nixlore: this patch is 872841 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/networking/v2raya/default.nix b/pkgs/tools/networking/v2raya/default.nix
diff --git a/pkgs/tools/networking/v2raya/package.json b/pkgs/tools/networking/v2raya/package.json
diff --git a/pkgs/tools/networking/v2raya/yarn.lock b/pkgs/tools/networking/v2raya/yarn.lock
diff --git a/pkgs/tools/networking/v2raya/yarn.nix b/pkgs/tools/networking/v2raya/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b2a78a21ecef72efa0b58d8398a940ee3ae0cb42.patch
