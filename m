From: "Mostly Void" <7rat13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] authelia: init at 4.37.5
Date: Tue, 27 Dec 2022 08:11:07 +0000
Message-ID: <207931.patch.0db3e73b95af@nixpkgs.nixlore.dev>
In-Reply-To: <207931@nixpkgs.nixlore.dev>
References: <207931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207931/commits/0db3e73b95aff37ecd05ddecb6f61299fca15cee
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/authelia/default.nix   |    80 +
 .../misc/authelia/package-lock.json           | 40177 ++++++++++++++++
 .../misc/authelia/vite.config.ts.patch        |    13 +
 pkgs/top-level/all-packages.nix               |     2 +
 4 files changed, 40272 insertions(+)
 create mode 100644 pkgs/applications/misc/authelia/default.nix
 create mode 100644 pkgs/applications/misc/authelia/package-lock.json
 create mode 100644 pkgs/applications/misc/authelia/vite.config.ts.patch

[nixlore: this patch is 1625063 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/misc/authelia/default.nix b/pkgs/applications/misc/authelia/default.nix
diff --git a/pkgs/applications/misc/authelia/package-lock.json b/pkgs/applications/misc/authelia/package-lock.json
diff --git a/pkgs/applications/misc/authelia/vite.config.ts.patch b/pkgs/applications/misc/authelia/vite.config.ts.patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0db3e73b95aff37ecd05ddecb6f61299fca15cee.patch
