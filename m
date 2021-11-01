From: "Johannes Schleifenbaum" <johannes@js-webcoding.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jellyfin-web: 10.7.7 -> 10.8.0
Date: Mon, 01 Nov 2021 08:26:51 +0000
Message-ID: <144082.patch.be8ccf1bf251@nixpkgs.nixlore.dev>
In-Reply-To: <144082@nixpkgs.nixlore.dev>
References: <144082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144082/commits/be8ccf1bf251b4123051d3217a504539f034119a
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jellyfin/node-composition.nix |    2 +-
 pkgs/servers/jellyfin/node-deps.nix        | 6713 +++++++++++---------
 pkgs/servers/jellyfin/web-update.sh        |    3 +-
 pkgs/servers/jellyfin/web.nix              |   19 +-
 4 files changed, 3549 insertions(+), 3188 deletions(-)

[nixlore: this patch is 435445 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/jellyfin/node-composition.nix b/pkgs/servers/jellyfin/node-composition.nix
diff --git a/pkgs/servers/jellyfin/node-deps.nix b/pkgs/servers/jellyfin/node-deps.nix
diff --git a/pkgs/servers/jellyfin/web-update.sh b/pkgs/servers/jellyfin/web-update.sh
diff --git a/pkgs/servers/jellyfin/web.nix b/pkgs/servers/jellyfin/web.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/be8ccf1bf251b4123051d3217a504539f034119a.patch
