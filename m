From: "Johannes Kirschbauer" <johannes.kirschbauer@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nodePackages.orval: init at 6.9.6
Date: Tue, 16 Aug 2022 09:45:21 +0000
Message-ID: <186921.patch.8a03bcaa1bd6@nixpkgs.nixlore.dev>
In-Reply-To: <186921@nixpkgs.nixlore.dev>
References: <186921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186921/commits/8a03bcaa1bd6ef8d61fe1f5df9d5e6c734004f4b
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/node-packages.json          |  797 +-
 .../node-packages/node-packages.nix           | 6703 +++++++++++------
 2 files changed, 4602 insertions(+), 2898 deletions(-)

[nixlore: this patch is 587148 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8a03bcaa1bd6ef8d61fe1f5df9d5e6c734004f4b.patch
