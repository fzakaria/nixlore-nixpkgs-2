From: "Jeff Huffman" <tejing@tejing.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vieb: 9.5.1 -> 9.6.0
Date: Thu, 23 Feb 2023 16:56:53 +0000
Message-ID: <217873.patch.056e7c94f718@nixpkgs.nixlore.dev>
In-Reply-To: <217873@nixpkgs.nixlore.dev>
References: <217873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217873/commits/056e7c94f7186782e795bb648f70267022042a38
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/vieb/default.nix      |   32 +-
 .../networking/browsers/vieb/package.json     |   49 -
 .../networking/browsers/vieb/pin.json         |    4 -
 .../networking/browsers/vieb/update.sh        |   41 -
 .../networking/browsers/vieb/yarn.lock        | 5177 ---------------
 .../networking/browsers/vieb/yarn.nix         | 5557 -----------------
 6 files changed, 14 insertions(+), 10846 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/vieb/package.json
 delete mode 100644 pkgs/applications/networking/browsers/vieb/pin.json
 delete mode 100755 pkgs/applications/networking/browsers/vieb/update.sh
 delete mode 100644 pkgs/applications/networking/browsers/vieb/yarn.lock
 delete mode 100644 pkgs/applications/networking/browsers/vieb/yarn.nix

[nixlore: this patch is 497776 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/browsers/vieb/default.nix b/pkgs/applications/networking/browsers/vieb/default.nix
diff --git a/pkgs/applications/networking/browsers/vieb/package.json b/pkgs/applications/networking/browsers/vieb/package.json
diff --git a/pkgs/applications/networking/browsers/vieb/pin.json b/pkgs/applications/networking/browsers/vieb/pin.json
diff --git a/pkgs/applications/networking/browsers/vieb/update.sh b/pkgs/applications/networking/browsers/vieb/update.sh
diff --git a/pkgs/applications/networking/browsers/vieb/yarn.lock b/pkgs/applications/networking/browsers/vieb/yarn.lock
diff --git a/pkgs/applications/networking/browsers/vieb/yarn.nix b/pkgs/applications/networking/browsers/vieb/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/056e7c94f7186782e795bb648f70267022042a38.patch
