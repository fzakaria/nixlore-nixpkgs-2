From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] generate-exprs-from-tarballs.pl: clearly broadcast auto-generation
Date: Wed, 09 Jun 2021 13:30:19 +0000
Message-ID: <126366.patch.a0c4e9863bdb@nixpkgs.nixlore.dev>
In-Reply-To: <126366@nixpkgs.nixlore.dev>
References: <126366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126366/commits/a0c4e9863bdb907e8487ba22aa70040fb0aa59d7
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/x11/xorg/default.nix             | 6475 +++++++++--------
 .../x11/xorg/generate-expr-from-tarballs.pl   |    1 +
 2 files changed, 3570 insertions(+), 2906 deletions(-)

[nixlore: this patch is 265583 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl

The whole patch: https://github.com/NixOS/nixpkgs/commit/a0c4e9863bdb907e8487ba22aa70040fb0aa59d7.patch
