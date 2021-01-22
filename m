From: "Arjun Velagapudi" <arjunvelagapudi@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] include ganache-cli in nodePackages
Date: Fri, 22 Jan 2021 22:24:18 +0000
Message-ID: <110549.patch.90d3a37c19bc@nixpkgs.nixlore.dev>
In-Reply-To: <110549@nixpkgs.nixlore.dev>
References: <110549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110549/commits/90d3a37c19bcf4970ec41a3794f4da534a34a8a2
X-GitHub-Login: arjunv27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/node-packages/composition.nix |    4 +-
 pkgs/development/node-packages/node-env.nix   |    8 +-
 .../node-packages/node-packages.json          |    1 +
 .../node-packages/node-packages.nix           | 6615 ++++++++---------
 4 files changed, 3229 insertions(+), 3399 deletions(-)

[nixlore: this patch is 598678 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition.nix b/pkgs/development/node-packages/composition.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/90d3a37c19bcf4970ec41a3794f4da534a34a8a2.patch
