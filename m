From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-stage-control: init at 1.17.0
Date: Tue, 26 Apr 2022 18:43:25 +0000
Message-ID: <170464.patch.1b1684c21f0b@nixpkgs.nixlore.dev>
In-Reply-To: <170464@nixpkgs.nixlore.dev>
References: <170464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170464/commits/1b1684c21f0bb449d53cddb81b5dabb528b377da
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/open-stage-control/default.nix      |   72 +
 .../generate-dependencies.sh                  |   18 +
 .../open-stage-control/node-composition.nix   |   17 +
 .../open-stage-control/node-packages.nix      | 8311 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |    5 +
 5 files changed, 8423 insertions(+)
 create mode 100644 pkgs/applications/audio/open-stage-control/default.nix
 create mode 100755 pkgs/applications/audio/open-stage-control/generate-dependencies.sh
 create mode 100644 pkgs/applications/audio/open-stage-control/node-composition.nix
 create mode 100644 pkgs/applications/audio/open-stage-control/node-packages.nix

[nixlore: this patch is 342609 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/audio/open-stage-control/default.nix b/pkgs/applications/audio/open-stage-control/default.nix
diff --git a/pkgs/applications/audio/open-stage-control/generate-dependencies.sh b/pkgs/applications/audio/open-stage-control/generate-dependencies.sh
diff --git a/pkgs/applications/audio/open-stage-control/node-composition.nix b/pkgs/applications/audio/open-stage-control/node-composition.nix
diff --git a/pkgs/applications/audio/open-stage-control/node-packages.nix b/pkgs/applications/audio/open-stage-control/node-packages.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1b1684c21f0bb449d53cddb81b5dabb528b377da.patch
