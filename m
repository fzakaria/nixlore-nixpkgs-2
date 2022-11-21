From: =?utf-8?q?Yannik_R=C3=B6del?= <hey@yannik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outline: 0.66.3 -> 0.67.0
Date: Mon, 21 Nov 2022 08:43:35 +0000
Message-ID: <202160.patch.4de63c6750f2@nixpkgs.nixlore.dev>
In-Reply-To: <202160@nixpkgs.nixlore.dev>
References: <202160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202160/commits/4de63c6750f2dcba7705f3a1bbbc16f05d6781de
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/outline.nix |   21 +-
 pkgs/servers/web-apps/outline/default.nix   |    4 +-
 pkgs/servers/web-apps/outline/yarn.lock     | 3104 ++++++++++---------
 pkgs/servers/web-apps/outline/yarn.nix      | 2672 ++++++++--------
 4 files changed, 3031 insertions(+), 2770 deletions(-)

[nixlore: this patch is 458815 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
diff --git a/pkgs/servers/web-apps/outline/yarn.lock b/pkgs/servers/web-apps/outline/yarn.lock
diff --git a/pkgs/servers/web-apps/outline/yarn.nix b/pkgs/servers/web-apps/outline/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4de63c6750f2dcba7705f3a1bbbc16f05d6781de.patch
