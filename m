From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vieb: init at 3.1.0
Date: Sun, 13 Dec 2020 12:52:14 +0000
Message-ID: <106821.patch.fa0c91432207@nixpkgs.nixlore.dev>
In-Reply-To: <106821@nixpkgs.nixlore.dev>
References: <106821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106821/commits/fa0c914322077d310f0051a058f56077e9ef8ec1
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/vieb/default.nix      |   58 +
 .../networking/browsers/vieb/package.json     |   45 +
 .../networking/browsers/vieb/yarn.lock        | 5236 +++++++++++++++
 .../networking/browsers/vieb/yarn.nix         | 5653 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |    4 +
 5 files changed, 10996 insertions(+)
 create mode 100644 pkgs/applications/networking/browsers/vieb/default.nix
 create mode 100644 pkgs/applications/networking/browsers/vieb/package.json
 create mode 100644 pkgs/applications/networking/browsers/vieb/yarn.lock
 create mode 100644 pkgs/applications/networking/browsers/vieb/yarn.nix

[nixlore: this patch is 453483 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/browsers/vieb/default.nix b/pkgs/applications/networking/browsers/vieb/default.nix
diff --git a/pkgs/applications/networking/browsers/vieb/package.json b/pkgs/applications/networking/browsers/vieb/package.json
diff --git a/pkgs/applications/networking/browsers/vieb/yarn.lock b/pkgs/applications/networking/browsers/vieb/yarn.lock
diff --git a/pkgs/applications/networking/browsers/vieb/yarn.nix b/pkgs/applications/networking/browsers/vieb/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/fa0c914322077d310f0051a058f56077e9ef8ec1.patch
