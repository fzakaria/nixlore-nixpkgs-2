From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] rPackages: regenerate CRAN hashes
Date: Wed, 05 Apr 2023 23:15:05 +0000
Message-ID: <224905.patch.bb87f2439280@nixpkgs.nixlore.dev>
In-Reply-To: <224905@nixpkgs.nixlore.dev>
References: <224905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224905/commits/bb87f24392803cff42f4a2151ddc47a16ac9f854
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/cran-packages.nix | 7060 +++++++++---------
 1 file changed, 3587 insertions(+), 3473 deletions(-)

[nixlore: this patch is 3238479 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/bb87f24392803cff42f4a2151ddc47a16ac9f854.patch
