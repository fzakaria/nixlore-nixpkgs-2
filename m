From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] plausible: convert to sha512 (regenerate via yarn2nix)
Date: Thu, 09 Dec 2021 11:17:24 +0000
Message-ID: <149834.patch.00f76ebd36a6@nixpkgs.nixlore.dev>
In-Reply-To: <149834@nixpkgs.nixlore.dev>
References: <149834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149834/commits/00f76ebd36a66bc417e84616cd4faed10fc0f793
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/plausible/yarn.nix | 1624 +++++++++++-----------
 1 file changed, 812 insertions(+), 812 deletions(-)

[nixlore: this patch is 317111 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/web-apps/plausible/yarn.nix b/pkgs/servers/web-apps/plausible/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/00f76ebd36a66bc417e84616cd4faed10fc0f793.patch
