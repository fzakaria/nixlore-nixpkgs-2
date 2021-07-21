From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] meshcentral: init at 0.8.87
Date: Wed, 21 Jul 2021 16:15:32 +0000
Message-ID: <130954.patch.39790153557c@nixpkgs.nixlore.dev>
In-Reply-To: <130954@nixpkgs.nixlore.dev>
References: <130954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130954/commits/39790153557ce5ff2355110ce40f17275ce631bf
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/meshcentral/default.nix  |   36 +
 pkgs/tools/admin/meshcentral/package.json |  123 +
 pkgs/tools/admin/meshcentral/update.sh    |   50 +
 pkgs/tools/admin/meshcentral/yarn.lock    | 7351 +++++++++++++++++++
 pkgs/tools/admin/meshcentral/yarn.nix     | 8005 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |    2 +
 6 files changed, 15567 insertions(+)
 create mode 100644 pkgs/tools/admin/meshcentral/default.nix
 create mode 100644 pkgs/tools/admin/meshcentral/package.json
 create mode 100755 pkgs/tools/admin/meshcentral/update.sh
 create mode 100644 pkgs/tools/admin/meshcentral/yarn.lock
 create mode 100644 pkgs/tools/admin/meshcentral/yarn.nix

[nixlore: this patch is 620857 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/meshcentral/default.nix b/pkgs/tools/admin/meshcentral/default.nix
diff --git a/pkgs/tools/admin/meshcentral/package.json b/pkgs/tools/admin/meshcentral/package.json
diff --git a/pkgs/tools/admin/meshcentral/update.sh b/pkgs/tools/admin/meshcentral/update.sh
diff --git a/pkgs/tools/admin/meshcentral/yarn.lock b/pkgs/tools/admin/meshcentral/yarn.lock
diff --git a/pkgs/tools/admin/meshcentral/yarn.nix b/pkgs/tools/admin/meshcentral/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/39790153557ce5ff2355110ce40f17275ce631bf.patch
