From: "Alexandre Macabies" <web+oss@zopieux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hastygram: init at 1.0.0
Date: Fri, 22 Jan 2021 18:23:51 +0000
Message-ID: <110523.patch.2578d5be05f6@nixpkgs.nixlore.dev>
In-Reply-To: <110523@nixpkgs.nixlore.dev>
References: <110523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110523/commits/2578d5be05f67cecd8ef23dbf2a4e76108e45691
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/hastygram/default.nix      |    79 +
 .../hastygram/generate-dependencies.sh        |    17 +
 .../python-modules/hastygram/package.json     |    38 +
 .../hastygram/yarn-dependencies.nix           | 12309 ++++++++++++++++
 pkgs/top-level/python-packages.nix            |     2 +
 5 files changed, 12445 insertions(+)
 create mode 100644 pkgs/development/python-modules/hastygram/default.nix
 create mode 100755 pkgs/development/python-modules/hastygram/generate-dependencies.sh
 create mode 100644 pkgs/development/python-modules/hastygram/package.json
 create mode 100644 pkgs/development/python-modules/hastygram/yarn-dependencies.nix

[nixlore: this patch is 497554 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/python-modules/hastygram/default.nix b/pkgs/development/python-modules/hastygram/default.nix
diff --git a/pkgs/development/python-modules/hastygram/generate-dependencies.sh b/pkgs/development/python-modules/hastygram/generate-dependencies.sh
diff --git a/pkgs/development/python-modules/hastygram/package.json b/pkgs/development/python-modules/hastygram/package.json
diff --git a/pkgs/development/python-modules/hastygram/yarn-dependencies.nix b/pkgs/development/python-modules/hastygram/yarn-dependencies.nix
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2578d5be05f67cecd8ef23dbf2a4e76108e45691.patch
