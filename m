From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] ldgallery: 2.0 -> 2.1
Date: Wed, 28 Sep 2022 14:04:20 +0000
Message-ID: <193337.patch.fa05093a4af4@nixpkgs.nixlore.dev>
In-Reply-To: <193337@nixpkgs.nixlore.dev>
References: <193337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193337/commits/fa05093a4af456f9647b9df71a1f36a0540967d0
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/ldgallery/compiler/default.nix   |    15 +-
 .../graphics/ldgallery/viewer/default.nix     |    11 +-
 .../graphics/ldgallery/viewer/generate.sh     |     7 +-
 .../ldgallery/viewer/node-composition.nix     |     2 +-
 .../ldgallery/viewer/node-packages.nix        | 12897 ++++++----------
 5 files changed, 4609 insertions(+), 8323 deletions(-)

[nixlore: this patch is 741447 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/graphics/ldgallery/compiler/default.nix b/pkgs/tools/graphics/ldgallery/compiler/default.nix
diff --git a/pkgs/tools/graphics/ldgallery/viewer/default.nix b/pkgs/tools/graphics/ldgallery/viewer/default.nix
diff --git a/pkgs/tools/graphics/ldgallery/viewer/generate.sh b/pkgs/tools/graphics/ldgallery/viewer/generate.sh
diff --git a/pkgs/tools/graphics/ldgallery/viewer/node-composition.nix b/pkgs/tools/graphics/ldgallery/viewer/node-composition.nix
diff --git a/pkgs/tools/graphics/ldgallery/viewer/node-packages.nix b/pkgs/tools/graphics/ldgallery/viewer/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/fa05093a4af456f9647b9df71a1f36a0540967d0.patch
