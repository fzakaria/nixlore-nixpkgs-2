From: "Camille M. (genesis)" <camillemondon@free.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] overleaf: init at 4.2
Date: Sat, 18 Feb 2023 00:19:23 +0000
Message-ID: <216889.patch.ca48822d6ffa@nixpkgs.nixlore.dev>
In-Reply-To: <216889@nixpkgs.nixlore.dev>
References: <216889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216889/commits/ca48822d6ffa6419b8890d98f89b7b12b2b712f9
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overleaf/ace-builds.patch  |    20 +
 pkgs/by-name/ov/overleaf/package-lock.json | 70237 +++++++++++++++++++
 pkgs/by-name/ov/overleaf/package.nix       |   208 +
 pkgs/by-name/ov/overleaf/update.sh         |    11 +
 4 files changed, 70476 insertions(+)
 create mode 100644 pkgs/by-name/ov/overleaf/ace-builds.patch
 create mode 100644 pkgs/by-name/ov/overleaf/package-lock.json
 create mode 100644 pkgs/by-name/ov/overleaf/package.nix
 create mode 100755 pkgs/by-name/ov/overleaf/update.sh

[nixlore: this patch is 2811711 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/ov/overleaf/ace-builds.patch b/pkgs/by-name/ov/overleaf/ace-builds.patch
diff --git a/pkgs/by-name/ov/overleaf/package-lock.json b/pkgs/by-name/ov/overleaf/package-lock.json
diff --git a/pkgs/by-name/ov/overleaf/package.nix b/pkgs/by-name/ov/overleaf/package.nix
diff --git a/pkgs/by-name/ov/overleaf/update.sh b/pkgs/by-name/ov/overleaf/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/ca48822d6ffa6419b8890d98f89b7b12b2b712f9.patch
