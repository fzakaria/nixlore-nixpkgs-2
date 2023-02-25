From: "Marcus Ilgner" <mail@marcusilgner.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.hygen: init at 6.2.11
Date: Sat, 25 Feb 2023 17:10:28 +0000
Message-ID: <218286.patch.0ad4207c2288@nixpkgs.nixlore.dev>
In-Reply-To: <218286@nixpkgs.nixlore.dev>
References: <218286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218286/commits/0ad4207c2288e704fe9cd788d778d5137541ba17
X-GitHub-Login: milgner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followed "17.19.5.1. Adding and Updating Javascript packages in nixpkgs"
which updated versions of other existing NodeJS packages, too.
---
 .../node-packages/node-packages.json          |     1 +
 .../node-packages/node-packages.nix           | 15111 +++++++++-------
 2 files changed, 8651 insertions(+), 6461 deletions(-)

[nixlore: this patch is 1274605 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0ad4207c2288e704fe9cd788d778d5137541ba17.patch
