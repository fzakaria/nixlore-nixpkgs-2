From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] texlive.tlpdb.nix: extract licensing information
Date: Sun, 18 Jun 2023 17:46:28 +0000
Message-ID: <238456.patch.8a22ed472e93@nixpkgs.nixlore.dev>
In-Reply-To: <238456@nixpkgs.nixlore.dev>
References: <238456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238456/commits/8a22ed472e93c8380a2c734466d65f25167da33f
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/tex/texlive/default.nix |    5 +
 pkgs/tools/typesetting/tex/texlive/tl2nix.sed |   27 +
 pkgs/tools/typesetting/tex/texlive/tlpdb.nix  | 4144 +++++++++++++++++
 3 files changed, 4176 insertions(+)

[nixlore: this patch is 1754816 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
diff --git a/pkgs/tools/typesetting/tex/texlive/tl2nix.sed b/pkgs/tools/typesetting/tex/texlive/tl2nix.sed
diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8a22ed472e93c8380a2c734466d65f25167da33f.patch
