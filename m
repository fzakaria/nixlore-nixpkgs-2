From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] texlive.tlpdb.nix: do not escape valid names
Date: Sat, 17 Jun 2023 13:27:44 +0000
Message-ID: <238266.patch.010cca7e0171@nixpkgs.nixlore.dev>
In-Reply-To: <238266@nixpkgs.nixlore.dev>
References: <238266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238266/commits/010cca7e01714cba4c73a4d21ea2fba8637222ff
X-GitHub-Login: SaltyKitkat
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

The whole patch: https://github.com/NixOS/nixpkgs/commit/010cca7e01714cba4c73a4d21ea2fba8637222ff.patch
