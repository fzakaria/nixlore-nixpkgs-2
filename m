From: "Vincenzo Mantova" <xworld21@users.sf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] texlive: align to json-formats.txt
Date: Sun, 02 May 2021 13:32:21 +0000
Message-ID: <121511.patch.b44fed6b36c5@nixpkgs.nixlore.dev>
In-Reply-To: <121511@nixpkgs.nixlore.dev>
References: <121511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121511/commits/b44fed6b36c53445019a613199eec91102d7f4ea
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/texlive/default.nix |    32 +-
 .../tex/texlive/texlive-snapshot.tlpdb.json   | 66358 +++++++---------
 .../typesetting/tex/texlive/tlpdb2json.pl     |   225 +-
 3 files changed, 27683 insertions(+), 38932 deletions(-)

[nixlore: this patch is 3204494 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/texlive-snapshot.tlpdb.json b/pkgs/tools/typesetting/tex/texlive/texlive-snapshot.tlpdb.json
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb2json.pl b/pkgs/tools/typesetting/tex/texlive/tlpdb2json.pl

The whole patch: https://github.com/NixOS/nixpkgs/commit/b44fed6b36c53445019a613199eec91102d7f4ea.patch
