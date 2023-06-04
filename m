From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.elpaDevelPackages: init
Date: Sun, 04 Jun 2023 17:03:40 +0000
Message-ID: <235947.patch.2d6b28f0680e@nixpkgs.nixlore.dev>
In-Reply-To: <235947@nixpkgs.nixlore.dev>
References: <235947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235947/commits/2d6b28f0680eb5a03c95d51101788ea7f0d70a33
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../elisp-packages/elpa-devel-generated.nix   | 6775 +++++++++++++++++
 .../elisp-packages/elpa-devel-packages.nix    |   62 +
 .../emacs/elisp-packages/emacs2nix.nix        |    4 +-
 .../emacs/elisp-packages/update-elpa-devel    |    4 +
 pkgs/top-level/emacs-packages.nix             |    7 +
 5 files changed, 6850 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/elpa-devel-generated.nix
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
 create mode 100755 pkgs/applications/editors/emacs/elisp-packages/update-elpa-devel

[nixlore: this patch is 264949 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-generated.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-generated.nix
diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-devel-packages.nix
diff --git a/pkgs/applications/editors/emacs/elisp-packages/emacs2nix.nix b/pkgs/applications/editors/emacs/elisp-packages/emacs2nix.nix
diff --git a/pkgs/applications/editors/emacs/elisp-packages/update-elpa-devel b/pkgs/applications/editors/emacs/elisp-packages/update-elpa-devel
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/2d6b28f0680eb5a03c95d51101788ea7f0d70a33.patch
