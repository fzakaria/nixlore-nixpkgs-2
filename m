From: "SnIcK" <ido.samuelson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tiktoken: add new package
Date: Sat, 04 Mar 2023 08:47:09 +0000
Message-ID: <219458.patch.08768159e94a@nixpkgs.nixlore.dev>
In-Reply-To: <219458@nixpkgs.nixlore.dev>
References: <219458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219458/commits/08768159e94a11161c65119490664201ba741ce0
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tiktoken/default.nix       |   39 +
 pkgs/top-level/all-packages.nix               | 4357 +++++++++--------
 pkgs/top-level/python-packages.nix            |  107 +-
 3 files changed, 2368 insertions(+), 2135 deletions(-)
 create mode 100644 pkgs/development/python-modules/tiktoken/default.nix

[nixlore: this patch is 451835 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/python-modules/tiktoken/default.nix b/pkgs/development/python-modules/tiktoken/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/08768159e94a11161c65119490664201ba741ce0.patch
