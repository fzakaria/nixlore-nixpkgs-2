From: "Alexandre Iooss" <erdnaxe@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scribe: init at unstable-2022-03-12
Date: Sun, 20 Mar 2022 22:06:34 +0000
Message-ID: <165022.patch.3f04feb20242@nixpkgs.nixlore.dev>
In-Reply-To: <165022@nixpkgs.nixlore.dev>
References: <165022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165022/commits/3f04feb20242d41be8c2d68915278e55891e34c1
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/scribe/default.nix  |   57 +
 pkgs/servers/scribe/package.json |   28 +
 pkgs/servers/scribe/shards.nix   |  152 +
 pkgs/servers/scribe/yarn.lock    | 6222 +++++++++++++++++++++++++++
 pkgs/servers/scribe/yarn.nix     | 6781 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |    2 +
 6 files changed, 13242 insertions(+)
 create mode 100644 pkgs/servers/scribe/default.nix
 create mode 100644 pkgs/servers/scribe/package.json
 create mode 100644 pkgs/servers/scribe/shards.nix
 create mode 100644 pkgs/servers/scribe/yarn.lock
 create mode 100644 pkgs/servers/scribe/yarn.nix

[nixlore: this patch is 599868 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/scribe/default.nix b/pkgs/servers/scribe/default.nix
diff --git a/pkgs/servers/scribe/package.json b/pkgs/servers/scribe/package.json
diff --git a/pkgs/servers/scribe/shards.nix b/pkgs/servers/scribe/shards.nix
diff --git a/pkgs/servers/scribe/yarn.lock b/pkgs/servers/scribe/yarn.lock
diff --git a/pkgs/servers/scribe/yarn.nix b/pkgs/servers/scribe/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3f04feb20242d41be8c2d68915278e55891e34c1.patch
