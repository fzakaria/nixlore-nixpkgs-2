From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.vite: init at 4.0.3
Date: Sun, 25 Dec 2022 17:23:48 +0000
Message-ID: <207708.patch.6dafc73e1b7f@nixpkgs.nixlore.dev>
In-Reply-To: <207708@nixpkgs.nixlore.dev>
References: <207708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207708/commits/6dafc73e1b7f08196d2d8afcd9276964a3728ca2
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix #180966
---
 .../node-packages/node-packages.json          |    1 +
 .../node-packages/node-packages.nix           | 9732 +++++++++--------
 2 files changed, 5049 insertions(+), 4684 deletions(-)

[nixlore: this patch is 904176 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6dafc73e1b7f08196d2d8afcd9276964a3728ca2.patch
