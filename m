From: "Juanjo Presa" <juanjop@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/64] emacsPackages.elpaDevelPackages: init
Date: Mon, 05 Jun 2023 12:06:39 +0000
Message-ID: <236079.patch.c7eb6eefbc6b@nixpkgs.nixlore.dev>
In-Reply-To: <236079@nixpkgs.nixlore.dev>
References: <236079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236079/commits/c7eb6eefbc6b679b906430cd111fa1d6c7675d61
X-GitHub-Login: NorfairKing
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

The whole patch: https://github.com/NixOS/nixpkgs/commit/c7eb6eefbc6b679b906430cd111fa1d6c7675d61.patch
