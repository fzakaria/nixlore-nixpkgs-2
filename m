From: "Raphael Robatsch" <raphael-git@tapesoftware.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nodePackages.lv_font_conv: drop
Date: Wed, 04 Jan 2023 15:22:29 +0000
Message-ID: <209046.patch.ea12f38fefcb@nixpkgs.nixlore.dev>
In-Reply-To: <209046@nixpkgs.nixlore.dev>
References: <209046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209046/commits/ea12f38fefcb3eb600c9c4cdfced9ec71b804cec
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in favour of the `lv_font_conv` built using buildNpmPackage.
---
 .../node-packages/node-packages.json          |     1 -
 .../node-packages/node-packages.nix           | 12127 ++++++++--------
 2 files changed, 6054 insertions(+), 6074 deletions(-)

[nixlore: this patch is 1108954 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/ea12f38fefcb3eb600c9c4cdfced9ec71b804cec.patch
