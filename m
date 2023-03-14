From: "penalty1083" <penalty1083@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geph.{cli,gui}: 4.7.8 -> 4.10.1
Date: Tue, 14 Mar 2023 10:52:44 +0000
Message-ID: <221156.patch.8f68c2d142d6@nixpkgs.nixlore.dev>
In-Reply-To: <221156@nixpkgs.nixlore.dev>
References: <221156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221156/commits/8f68c2d142d65388f5252cd0266c7aa60096902f
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/geph/Cargo.lock  | 4451 +++++++++++++++++
 pkgs/applications/networking/geph/default.nix |   95 +-
 .../networking/geph/package-lock.json         | 3658 --------------
 3 files changed, 4520 insertions(+), 3684 deletions(-)
 create mode 100644 pkgs/applications/networking/geph/Cargo.lock
 delete mode 100644 pkgs/applications/networking/geph/package-lock.json

[nixlore: this patch is 267585 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/geph/Cargo.lock b/pkgs/applications/networking/geph/Cargo.lock
diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
diff --git a/pkgs/applications/networking/geph/package-lock.json b/pkgs/applications/networking/geph/package-lock.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/8f68c2d142d65388f5252cd0266c7aa60096902f.patch
