From: =?utf-8?q?Bastian_K=C3=B6cher?= <info@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-analyzer: 2021-02-22 -> 2021-03-01
Date: Mon, 01 Mar 2021 11:23:57 +0000
Message-ID: <114739.patch.d8ce2df744a7@nixpkgs.nixlore.dev>
In-Reply-To: <114739@nixpkgs.nixlore.dev>
References: <114739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114739/commits/d8ce2df744a7a92ee45ec2a98796a2053df5996c
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.nix           | 4643 +++++++++--------
 .../tools/rust/rust-analyzer/default.nix      |    6 +-
 .../rust-analyzer/build-deps/package.json     |    6 +-
 3 files changed, 2373 insertions(+), 2282 deletions(-)

[nixlore: this patch is 464260 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/tools/rust/rust-analyzer/default.nix b/pkgs/development/tools/rust/rust-analyzer/default.nix
diff --git a/pkgs/misc/vscode-extensions/rust-analyzer/build-deps/package.json b/pkgs/misc/vscode-extensions/rust-analyzer/build-deps/package.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/d8ce2df744a7a92ee45ec2a98796a2053df5996c.patch
