From: "Vincenzo Mantova" <xworld21@users.sf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] fixup! texlive: align to json-formats.txt
Date: Sun, 02 May 2021 13:32:22 +0000
Message-ID: <121511.patch.8fbd9df35928@nixpkgs.nixlore.dev>
In-Reply-To: <121511@nixpkgs.nixlore.dev>
References: <121511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121511/commits/8fbd9df35928e663a5af0f8bafc46a162e51f0e6
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/texlive/default.nix |    15 +-
 .../tex/texlive/texlive-snapshot.tlpdb.json   | 11890 ++++++++++------
 .../typesetting/tex/texlive/tlpdb2json.pl     |    59 +-
 3 files changed, 7960 insertions(+), 4004 deletions(-)

[nixlore: this patch is 1655737 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/texlive-snapshot.tlpdb.json b/pkgs/tools/typesetting/tex/texlive/texlive-snapshot.tlpdb.json
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb2json.pl b/pkgs/tools/typesetting/tex/texlive/tlpdb2json.pl

The whole patch: https://github.com/NixOS/nixpkgs/commit/8fbd9df35928e663a5af0f8bafc46a162e51f0e6.patch
