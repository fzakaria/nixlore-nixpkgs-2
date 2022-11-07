From: "Terje Larsen" <terlar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages.localtunnel: init at 2.0.2
Date: Mon, 07 Nov 2022 11:13:49 +0000
Message-ID: <200010.patch.cd5c84e886f3@nixpkgs.nixlore.dev>
In-Reply-To: <200010@nixpkgs.nixlore.dev>
References: <200010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200010/commits/cd5c84e886f34520a088e92cc8379454c985cb97
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #186841
---
 .../node-packages/main-programs.nix           |    1 +
 .../node-packages/node-packages.json          |    1 +
 .../node-packages/node-packages.nix           | 4400 ++++++++---------
 3 files changed, 2027 insertions(+), 2375 deletions(-)

[nixlore: this patch is 392221 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/cd5c84e886f34520a088e92cc8379454c985cb97.patch
