From: "Peter Stuart" <peter@peterstuart.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodePackages: regenerate
Date: Sat, 19 Dec 2020 13:57:16 +0000
Message-ID: <107200.patch.865c012c1dfa@nixpkgs.nixlore.dev>
In-Reply-To: <107200@nixpkgs.nixlore.dev>
References: <107200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107200/commits/865c012c1dfa3462cb7632e85b10b3b2e177ddac
X-GitHub-Login: peterstuart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/node-packages/composition.nix |    4 +-
 pkgs/development/node-packages/node-env.nix   |    8 +-
 .../node-packages/node-packages.nix           | 5129 +++++++++--------
 3 files changed, 2691 insertions(+), 2450 deletions(-)

[nixlore: this patch is 508043 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/865c012c1dfa3462cb7632e85b10b3b2e177ddac.patch
