From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] akkoma-frontends/admin-fe: init at unstable-2022-09-10
Date: Wed, 21 Sep 2022 19:09:56 +0000
Message-ID: <192285.patch.628b61f33fcb@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285/commits/628b61f33fcbb2530da55e9419c99bc5924675ad
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/akkoma/admin-fe/default.nix |    84 +
 pkgs/servers/akkoma/admin-fe/deps.patch  |    46 +
 pkgs/servers/akkoma/admin-fe/yarn.lock   | 12493 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |     1 +
 4 files changed, 12624 insertions(+)
 create mode 100644 pkgs/servers/akkoma/admin-fe/default.nix
 create mode 100644 pkgs/servers/akkoma/admin-fe/deps.patch
 create mode 100644 pkgs/servers/akkoma/admin-fe/yarn.lock

[nixlore: this patch is 584649 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/akkoma/admin-fe/default.nix b/pkgs/servers/akkoma/admin-fe/default.nix
diff --git a/pkgs/servers/akkoma/admin-fe/deps.patch b/pkgs/servers/akkoma/admin-fe/deps.patch
diff --git a/pkgs/servers/akkoma/admin-fe/yarn.lock b/pkgs/servers/akkoma/admin-fe/yarn.lock
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/628b61f33fcbb2530da55e9419c99bc5924675ad.patch
