From: "Ember Keske" <git@n0emis.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zammad: 5.1.1 -> 5.4.1
Date: Fri, 12 May 2023 17:57:45 +0000
Message-ID: <231512.patch.31edd3569233@nixpkgs.nixlore.dev>
In-Reply-To: <231512@nixpkgs.nixlore.dev>
References: <231512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231512/commits/31edd356923369bc09cccefb85abc5affd368eb4
X-GitHub-Login: n0emis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/misc/zammad/default.nix        |    18 +-
 .../networking/misc/zammad/gemset.nix         |  1026 +-
 .../networking/misc/zammad/package.json       |   156 +-
 .../networking/misc/zammad/source.json        |     4 +-
 .../networking/misc/zammad/update.nix         |     2 +
 .../networking/misc/zammad/update.sh          |     2 +-
 .../networking/misc/zammad/yarn.lock          | 11503 ++++++++++++++--
 .../networking/misc/zammad/yarn.nix           | 11401 ++++++++++++++-
 8 files changed, 21895 insertions(+), 2217 deletions(-)

[nixlore: this patch is 1240599 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
diff --git a/pkgs/applications/networking/misc/zammad/gemset.nix b/pkgs/applications/networking/misc/zammad/gemset.nix
diff --git a/pkgs/applications/networking/misc/zammad/package.json b/pkgs/applications/networking/misc/zammad/package.json
diff --git a/pkgs/applications/networking/misc/zammad/source.json b/pkgs/applications/networking/misc/zammad/source.json
diff --git a/pkgs/applications/networking/misc/zammad/update.nix b/pkgs/applications/networking/misc/zammad/update.nix
diff --git a/pkgs/applications/networking/misc/zammad/update.sh b/pkgs/applications/networking/misc/zammad/update.sh
diff --git a/pkgs/applications/networking/misc/zammad/yarn.lock b/pkgs/applications/networking/misc/zammad/yarn.lock
diff --git a/pkgs/applications/networking/misc/zammad/yarn.nix b/pkgs/applications/networking/misc/zammad/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/31edd356923369bc09cccefb85abc5affd368eb4.patch
