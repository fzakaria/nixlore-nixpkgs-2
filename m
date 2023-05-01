From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] heroic: 2.6.2 -> 2.7.1
Date: Mon, 01 May 2023 20:03:34 +0000
Message-ID: <229355.patch.99e1385ccf49@nixpkgs.nixlore.dev>
In-Reply-To: <229355@nixpkgs.nixlore.dev>
References: <229355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229355/commits/99e1385ccf495ffc0f1b704d362d14c03df19e2f
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/heroic/default.nix  |    5 +-
 pkgs/games/heroic/package.json |  145 +-
 pkgs/games/heroic/yarn.lock    | 3613 +++++++++++++++++++-------------
 pkgs/games/heroic/yarn.nix     | 2776 +++++++++++++++---------
 4 files changed, 4055 insertions(+), 2484 deletions(-)

[nixlore: this patch is 485821 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/games/heroic/default.nix b/pkgs/games/heroic/default.nix
diff --git a/pkgs/games/heroic/package.json b/pkgs/games/heroic/package.json
diff --git a/pkgs/games/heroic/yarn.lock b/pkgs/games/heroic/yarn.lock
diff --git a/pkgs/games/heroic/yarn.nix b/pkgs/games/heroic/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/99e1385ccf495ffc0f1b704d362d14c03df19e2f.patch
