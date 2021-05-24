From: "Gabriel Ebner" <gebner@gebner.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uivonim: init at unstable-2021-05-24
Date: Mon, 24 May 2021 15:40:23 +0000
Message-ID: <124270.patch.c2fbb335d50a@nixpkgs.nixlore.dev>
In-Reply-To: <124270@nixpkgs.nixlore.dev>
References: <124270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124270/commits/c2fbb335d50a2aefda82e1d09a861eeaf168a185
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/uivonim/default.nix |   73 +
 .../applications/editors/uivonim/package.json |   71 +
 pkgs/applications/editors/uivonim/yarn.lock   | 5062 +++++++++++++++
 pkgs/applications/editors/uivonim/yarn.nix    | 5725 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |    2 +
 5 files changed, 10933 insertions(+)
 create mode 100644 pkgs/applications/editors/uivonim/default.nix
 create mode 100644 pkgs/applications/editors/uivonim/package.json
 create mode 100644 pkgs/applications/editors/uivonim/yarn.lock
 create mode 100644 pkgs/applications/editors/uivonim/yarn.nix

[nixlore: this patch is 453753 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/uivonim/default.nix b/pkgs/applications/editors/uivonim/default.nix
diff --git a/pkgs/applications/editors/uivonim/package.json b/pkgs/applications/editors/uivonim/package.json
diff --git a/pkgs/applications/editors/uivonim/yarn.lock b/pkgs/applications/editors/uivonim/yarn.lock
diff --git a/pkgs/applications/editors/uivonim/yarn.nix b/pkgs/applications/editors/uivonim/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/c2fbb335d50a2aefda82e1d09a861eeaf168a185.patch
