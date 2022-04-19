From: "jslll135" <js454554@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] geph: init at 4.5.0-beta.1
Date: Tue, 19 Apr 2022 13:03:37 +0000
Message-ID: <169326.patch.62a7b92e45bd@nixpkgs.nixlore.dev>
In-Reply-To: <169326@nixpkgs.nixlore.dev>
References: <169326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169326/commits/62a7b92e45bd4eb9fb2e022ade376c052fca2d12
X-GitHub-Login: jslll135
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/geph/cargo.patch |    25 +
 pkgs/applications/networking/geph/default.nix |   128 +
 .../networking/geph/generate-dependencies.sh  |    22 +
 .../networking/geph/node-composition.nix      |    17 +
 .../networking/geph/node-packages.nix         | 18583 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |     2 +
 6 files changed, 18777 insertions(+)
 create mode 100644 pkgs/applications/networking/geph/cargo.patch
 create mode 100644 pkgs/applications/networking/geph/default.nix
 create mode 100644 pkgs/applications/networking/geph/generate-dependencies.sh
 create mode 100644 pkgs/applications/networking/geph/node-composition.nix
 create mode 100644 pkgs/applications/networking/geph/node-packages.nix

[nixlore: this patch is 726491 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/geph/cargo.patch b/pkgs/applications/networking/geph/cargo.patch
diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
diff --git a/pkgs/applications/networking/geph/generate-dependencies.sh b/pkgs/applications/networking/geph/generate-dependencies.sh
diff --git a/pkgs/applications/networking/geph/node-composition.nix b/pkgs/applications/networking/geph/node-composition.nix
diff --git a/pkgs/applications/networking/geph/node-packages.nix b/pkgs/applications/networking/geph/node-packages.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/62a7b92e45bd4eb9fb2e022ade376c052fca2d12.patch
