From: "mib" <mib@kanp.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] slipstream: use buildMavenPackage
Date: Tue, 13 Jun 2023 23:17:21 +0000
Message-ID: <237651.patch.f70b53ea0b20@nixpkgs.nixlore.dev>
In-Reply-To: <237651@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651/commits/f70b53ea0b207fd2b6f380d4b439bd677ad851e6
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/slipstream/default.nix       | 17 ++++++++---------
 pkgs/tools/games/slipstream/project-info.json |  1 -
 2 files changed, 8 insertions(+), 10 deletions(-)
 delete mode 100644 pkgs/tools/games/slipstream/project-info.json

[nixlore: this patch is 814683 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/games/slipstream/default.nix b/pkgs/tools/games/slipstream/default.nix
diff --git a/pkgs/tools/games/slipstream/project-info.json b/pkgs/tools/games/slipstream/project-info.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/f70b53ea0b207fd2b6f380d4b439bd677ad851e6.patch
