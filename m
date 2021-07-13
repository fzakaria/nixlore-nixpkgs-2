From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive: use sha256
Date: Tue, 13 Jul 2021 13:31:24 +0000
Message-ID: <130097.patch.362176755027@nixpkgs.nixlore.dev>
In-Reply-To: <130097@nixpkgs.nixlore.dev>
References: <130097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130097/commits/3621767550271bad15b3f7654b591ff355007bb9
X-GitHub-Login: Stunkymonkey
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

The whole patch: https://github.com/NixOS/nixpkgs/commit/3621767550271bad15b3f7654b591ff355007bb9.patch
