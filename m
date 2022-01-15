From: "hqurve" <hqurve@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antora: replace site-generator-default with site-generator
Date: Sat, 15 Jan 2022 16:46:14 +0000
Message-ID: <155128.patch.6a5f606bf06d@nixpkgs.nixlore.dev>
In-Reply-To: <155128@nixpkgs.nixlore.dev>
References: <155128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155128/commits/6a5f606bf06d9eb79eb78d54f0f79764357adf18
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |    2 +-
 .../node-packages/node-packages.nix           | 7692 ++++++++---------
 .../tools/documentation/antora/default.nix    |    2 +-
 3 files changed, 3529 insertions(+), 4167 deletions(-)

[nixlore: this patch is 748928 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/tools/documentation/antora/default.nix b/pkgs/development/tools/documentation/antora/default.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6a5f606bf06d9eb79eb78d54f0f79764357adf18.patch
