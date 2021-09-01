From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] meilisearch: 0.9.0 -> 0.21.1
Date: Wed, 01 Sep 2021 06:28:46 +0000
Message-ID: <136353.patch.74a79cdb66e9@nixpkgs.nixlore.dev>
In-Reply-To: <136353@nixpkgs.nixlore.dev>
References: <136353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136353/commits/74a79cdb66e97c07361e7c95dd5e01f65afbecd2
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/meilisearch/Cargo.nix     | 11200 ++++++++++++++++
 .../search/meilisearch/crate-hashes.json      |    13 +
 pkgs/servers/search/meilisearch/default.nix   |   258 +-
 .../unify-pest-dependency-version.patch       |    74 +
 pkgs/top-level/all-packages.nix               |     2 +-
 5 files changed, 11528 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/servers/search/meilisearch/Cargo.nix
 create mode 100644 pkgs/servers/search/meilisearch/crate-hashes.json
 create mode 100644 pkgs/servers/search/meilisearch/unify-pest-dependency-version.patch

[nixlore: this patch is 372261 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/search/meilisearch/Cargo.nix b/pkgs/servers/search/meilisearch/Cargo.nix
diff --git a/pkgs/servers/search/meilisearch/crate-hashes.json b/pkgs/servers/search/meilisearch/crate-hashes.json
diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix
diff --git a/pkgs/servers/search/meilisearch/unify-pest-dependency-version.patch b/pkgs/servers/search/meilisearch/unify-pest-dependency-version.patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/74a79cdb66e97c07361e7c95dd5e01f65afbecd2.patch
