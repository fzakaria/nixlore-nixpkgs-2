From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] texlive.tlpdb.nix: do not escape valid names
Date: Sat, 17 Jun 2023 12:08:42 +0000
Message-ID: <238251.patch.1184667b5b10@nixpkgs.nixlore.dev>
In-Reply-To: <238251@nixpkgs.nixlore.dev>
References: <238251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238251/commits/1184667b5b10cd7cc354f20f0e8df91108ad4a55
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/typesetting/tex/texlive/tl2nix.sed |    5 +-
 pkgs/tools/typesetting/tex/texlive/tlpdb.nix  | 8588 ++++++++---------
 2 files changed, 4297 insertions(+), 4296 deletions(-)

[nixlore: this patch is 1335485 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1184667b5b10cd7cc354f20f0e8df91108ad4a55.patch
