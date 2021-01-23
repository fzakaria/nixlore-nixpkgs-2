From: "ryneeverett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hindsight: init at 2021.01.16
Date: Sat, 23 Jan 2021 19:18:01 +0000
Message-ID: <110620.patch.13526d8d58cb@nixpkgs.nixlore.dev>
In-Reply-To: <110620@nixpkgs.nixlore.dev>
References: <110620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110620/commits/13526d8d58cb9837d3735cd004b871d3e26ae1cb
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |    3 +
 .../node-packages/node-packages.nix           | 6865 +++++++++--------
 .../python-modules/puremagic/default.nix      |   30 +
 .../python-modules/xlsx2html/default.nix      |   25 +
 pkgs/development/tools/hindsight/default.nix  |   70 +
 pkgs/top-level/all-packages.nix               |    2 +
 pkgs/top-level/python-packages.nix            |    2 +
 7 files changed, 3612 insertions(+), 3385 deletions(-)
 create mode 100644 pkgs/development/python-modules/puremagic/default.nix
 create mode 100644 pkgs/development/python-modules/xlsx2html/default.nix
 create mode 100644 pkgs/development/tools/hindsight/default.nix

[nixlore: this patch is 614587 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/python-modules/puremagic/default.nix b/pkgs/development/python-modules/puremagic/default.nix
diff --git a/pkgs/development/python-modules/xlsx2html/default.nix b/pkgs/development/python-modules/xlsx2html/default.nix
diff --git a/pkgs/development/tools/hindsight/default.nix b/pkgs/development/tools/hindsight/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/13526d8d58cb9837d3735cd004b871d3e26ae1cb.patch
