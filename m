From: "Ember 'n0emis' Keske" <git@n0emis.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zammad: 5.0.1 -> 5.1.0
Date: Mon, 21 Mar 2022 10:00:30 +0000
Message-ID: <165091.patch.3b7e8f9f7f37@nixpkgs.nixlore.dev>
In-Reply-To: <165091@nixpkgs.nixlore.dev>
References: <165091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165091/commits/3b7e8f9f7f3723964203a88f4e7d84b0588f23c4
X-GitHub-Login: n0emis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/misc/zammad/default.nix        |    6 +-
 .../networking/misc/zammad/gemset.nix         | 2412 ++++++--------
 .../networking/misc/zammad/package.json       |   26 +-
 .../networking/misc/zammad/source.json        |   10 +-
 .../networking/misc/zammad/update.nix         |    2 +
 .../networking/misc/zammad/update.sh          |    4 +-
 .../networking/misc/zammad/yarn.lock          | 2944 ++++++-----------
 .../networking/misc/zammad/yarn.nix           | 2640 +++++----------
 8 files changed, 2818 insertions(+), 5226 deletions(-)

[nixlore: this patch is 431102 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/misc/zammad/default.nix b/pkgs/applications/networking/misc/zammad/default.nix
diff --git a/pkgs/applications/networking/misc/zammad/gemset.nix b/pkgs/applications/networking/misc/zammad/gemset.nix
diff --git a/pkgs/applications/networking/misc/zammad/package.json b/pkgs/applications/networking/misc/zammad/package.json
diff --git a/pkgs/applications/networking/misc/zammad/source.json b/pkgs/applications/networking/misc/zammad/source.json
diff --git a/pkgs/applications/networking/misc/zammad/update.nix b/pkgs/applications/networking/misc/zammad/update.nix
diff --git a/pkgs/applications/networking/misc/zammad/update.sh b/pkgs/applications/networking/misc/zammad/update.sh
diff --git a/pkgs/applications/networking/misc/zammad/yarn.lock b/pkgs/applications/networking/misc/zammad/yarn.lock
diff --git a/pkgs/applications/networking/misc/zammad/yarn.nix b/pkgs/applications/networking/misc/zammad/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3b7e8f9f7f3723964203a88f4e7d84b0588f23c4.patch
