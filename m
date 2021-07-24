From: =?utf-8?q?Felix_B=C3=BChler?= <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] texlive: use sha256 (#130097)
Date: Sat, 24 Jul 2021 13:44:27 +0000
Message-ID: <131345.patch.b82409869abb@nixpkgs.nixlore.dev>
In-Reply-To: <131345@nixpkgs.nixlore.dev>
References: <131345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131345/commits/b82409869abb3c92d80f1a9b854ad51ba9a7bd7d
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/texlive/default.nix |     3 +-
 .../typesetting/tex/texlive/fixHashes.awk     |     2 +-
 .../typesetting/tex/texlive/fixedHashes.nix   | 18186 ++++++++--------
 3 files changed, 9095 insertions(+), 9096 deletions(-)

[nixlore: this patch is 1221100 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/fixHashes.awk b/pkgs/tools/typesetting/tex/texlive/fixHashes.awk
diff --git a/pkgs/tools/typesetting/tex/texlive/fixedHashes.nix b/pkgs/tools/typesetting/tex/texlive/fixedHashes.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b82409869abb3c92d80f1a9b854ad51ba9a7bd7d.patch
