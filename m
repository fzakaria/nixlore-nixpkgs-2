From: =?utf-8?q?PedroHLC_=E2=98=AD?= <root@pedrohlc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fx_cast: 0.1.2 -> 0.2.0
Date: Thu, 09 Jun 2022 13:20:57 +0000
Message-ID: <177030.patch.c068aa6975b7@nixpkgs.nixlore.dev>
In-Reply-To: <177030@nixpkgs.nixlore.dev>
References: <177030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177030/commits/c068aa6975b7b3be27e5c91fc2954ba09926bed9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviews:

- Just makes the error message a bit nicer. (kevincox)

Co-authored-by: Kevin Cox <kevincox@kevincox.ca>
(cherry picked from commit 6850695d67d7eb22706554af02e40f0eabb6af88)
---
 pkgs/tools/misc/fx_cast/default.nix       |   14 +-
 pkgs/tools/misc/fx_cast/node-env.nix      |  117 +-
 pkgs/tools/misc/fx_cast/node-packages.nix | 1773 ++++++----
 pkgs/tools/misc/fx_cast/package-lock.json | 3755 +++++++++++++++++----
 pkgs/tools/misc/fx_cast/package.json      |   41 +-
 5 files changed, 4283 insertions(+), 1417 deletions(-)

[nixlore: this patch is 301490 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/misc/fx_cast/default.nix b/pkgs/tools/misc/fx_cast/default.nix
diff --git a/pkgs/tools/misc/fx_cast/node-env.nix b/pkgs/tools/misc/fx_cast/node-env.nix
diff --git a/pkgs/tools/misc/fx_cast/node-packages.nix b/pkgs/tools/misc/fx_cast/node-packages.nix
diff --git a/pkgs/tools/misc/fx_cast/package-lock.json b/pkgs/tools/misc/fx_cast/package-lock.json
diff --git a/pkgs/tools/misc/fx_cast/package.json b/pkgs/tools/misc/fx_cast/package.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/c068aa6975b7b3be27e5c91fc2954ba09926bed9.patch
