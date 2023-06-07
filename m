From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] texlive_latest: init at 2023.20230807
Date: Wed, 07 Jun 2023 01:36:59 +0000
Message-ID: <236382.patch.ea56a0065ee1@nixpkgs.nixlore.dev>
In-Reply-To: <236382@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382/commits/ea56a0065ee13aa2ba724886ea8e2b96b4c8a970
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tex/texlive/latest/default.nix            | 90 +++++++++++++++++++
 .../tex/texlive/latest/fixed-hashes.nix       |  1 +
 .../typesetting/tex/texlive/latest/tlpdb.nix  |  1 +
 pkgs/top-level/all-packages.nix               |  3 +
 4 files changed, 95 insertions(+)
 create mode 100644 pkgs/tools/typesetting/tex/texlive/latest/default.nix
 create mode 100644 pkgs/tools/typesetting/tex/texlive/latest/fixed-hashes.nix
 create mode 100644 pkgs/tools/typesetting/tex/texlive/latest/tlpdb.nix

[nixlore: this patch is 427598 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive/latest/default.nix b/pkgs/tools/typesetting/tex/texlive/latest/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/latest/fixed-hashes.nix b/pkgs/tools/typesetting/tex/texlive/latest/fixed-hashes.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/latest/tlpdb.nix b/pkgs/tools/typesetting/tex/texlive/latest/tlpdb.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ea56a0065ee13aa2ba724886ea8e2b96b4c8a970.patch
