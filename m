From: "Austin Butler" <austinabutler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.matklad.rust-analyzer: 0.2.834 -> 0.2.975
Date: Mon, 21 Mar 2022 07:03:49 +0000
Message-ID: <165067.patch.2612771fb8cc@nixpkgs.nixlore.dev>
In-Reply-To: <165067@nixpkgs.nixlore.dev>
References: <165067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165067/commits/2612771fb8ccda2312651803b09e986e90134c52
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust-analyzer/build-deps/package.json     |   27 +-
 .../extensions/rust-analyzer/default.nix      |    4 +-
 .../vscode/extensions/rust-analyzer/update.sh |   49 +
 pkgs/development/node-packages/generate.sh    |    2 +-
 .../node-packages/node-packages.nix           | 6023 ++++++++---------
 .../tools/rust/rust-analyzer/update.sh        |    1 +
 6 files changed, 3050 insertions(+), 3056 deletions(-)
 create mode 100755 pkgs/applications/editors/vscode/extensions/rust-analyzer/update.sh

[nixlore: this patch is 574923 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/vscode/extensions/rust-analyzer/build-deps/package.json b/pkgs/applications/editors/vscode/extensions/rust-analyzer/build-deps/package.json
diff --git a/pkgs/applications/editors/vscode/extensions/rust-analyzer/default.nix b/pkgs/applications/editors/vscode/extensions/rust-analyzer/default.nix
diff --git a/pkgs/applications/editors/vscode/extensions/rust-analyzer/update.sh b/pkgs/applications/editors/vscode/extensions/rust-analyzer/update.sh
diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/tools/rust/rust-analyzer/update.sh b/pkgs/development/tools/rust/rust-analyzer/update.sh

The whole patch: https://github.com/NixOS/nixpkgs/commit/2612771fb8ccda2312651803b09e986e90134c52.patch
