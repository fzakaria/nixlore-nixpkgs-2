From: "Jonathan del Strother" <jdelStrother@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages: add aws-cdk
Date: Fri, 13 May 2022 15:40:31 +0000
Message-ID: <172883.patch.9b015b6c16ae@nixpkgs.nixlore.dev>
In-Reply-To: <172883@nixpkgs.nixlore.dev>
References: <172883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172883/commits/9b015b6c16ae725e1b092fc2dfb61db4962a1aad
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |    1 +
 .../node-packages/node-packages.nix           | 2900 ++++++++---------
 2 files changed, 1382 insertions(+), 1519 deletions(-)

[nixlore: this patch is 297463 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9b015b6c16ae725e1b092fc2dfb61db4962a1aad.patch
