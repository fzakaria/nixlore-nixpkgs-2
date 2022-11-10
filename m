From: "Thomas Boerger" <thomas@webhippie.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyseerr: init at 1.2.1
Date: Thu, 10 Nov 2022 22:45:47 +0000
Message-ID: <200599.patch.210e34b9d83c@nixpkgs.nixlore.dev>
In-Reply-To: <200599@nixpkgs.nixlore.dev>
References: <200599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200599/commits/210e34b9d83c449e91cf8d444405840c74293a0c
X-GitHub-Login: tboerger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jellyseerr/default.nix  |    59 +
 pkgs/servers/jellyseerr/package.json |   242 +
 pkgs/servers/jellyseerr/update.sh    |    22 +
 pkgs/servers/jellyseerr/yarn.lock    | 12923 +++++++++++++++++++++++
 pkgs/servers/jellyseerr/yarn.nix     | 13709 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |     2 +
 6 files changed, 26957 insertions(+)
 create mode 100644 pkgs/servers/jellyseerr/default.nix
 create mode 100644 pkgs/servers/jellyseerr/package.json
 create mode 100755 pkgs/servers/jellyseerr/update.sh
 create mode 100644 pkgs/servers/jellyseerr/yarn.lock
 create mode 100644 pkgs/servers/jellyseerr/yarn.nix

[nixlore: this patch is 1229868 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/jellyseerr/default.nix b/pkgs/servers/jellyseerr/default.nix
diff --git a/pkgs/servers/jellyseerr/package.json b/pkgs/servers/jellyseerr/package.json
diff --git a/pkgs/servers/jellyseerr/update.sh b/pkgs/servers/jellyseerr/update.sh
diff --git a/pkgs/servers/jellyseerr/yarn.lock b/pkgs/servers/jellyseerr/yarn.lock
diff --git a/pkgs/servers/jellyseerr/yarn.nix b/pkgs/servers/jellyseerr/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/210e34b9d83c449e91cf8d444405840c74293a0c.patch
