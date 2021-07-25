From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-analyzer: 2021-07-12 -> 2021-07-26
Date: Sun, 25 Jul 2021 18:33:13 +0000
Message-ID: <131502.patch.67efb9a7634a@nixpkgs.nixlore.dev>
In-Reply-To: <131502@nixpkgs.nixlore.dev>
References: <131502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131502/commits/67efb9a7634a38e9b9de27064146bb1aee9770af
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.nix           | 3438 +++++++++--------
 .../tools/rust/rust-analyzer/default.nix      |    6 +-
 .../rust-analyzer/build-deps/package.json     |   26 +-
 3 files changed, 1947 insertions(+), 1523 deletions(-)

[nixlore: this patch is 262813 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
diff --git a/pkgs/misc/vscode-extensions/rust-analyzer/build-deps/package.json b/pkgs/misc/vscode-extensions/rust-analyzer/build-deps/package.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/67efb9a7634a38e9b9de27064146bb1aee9770af.patch
