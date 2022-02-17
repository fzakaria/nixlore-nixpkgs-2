From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins: update
Date: Thu, 17 Feb 2022 16:44:18 +0000
Message-ID: <160484.patch.3e27c943c9bd@nixpkgs.nixlore.dev>
In-Reply-To: <160484@nixpkgs.nixlore.dev>
References: <160484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160484/commits/3e27c943c9bd9ba1067feb54120567f1488cf05c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 pkgs/applications/editors/vim/plugins/update.py --github-token=$GITHUB_TOKEN --input-names pkgs/applications/editors/vim/plugins/lua-plugin-names
---
 .../editors/vim/plugins/generated.nix         | 12181 +---------------
 .../editors/vim/plugins/lua-plugin-names      |     3 +
 2 files changed, 44 insertions(+), 12140 deletions(-)
 create mode 100644 pkgs/applications/editors/vim/plugins/lua-plugin-names

[nixlore: this patch is 408594 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
diff --git a/pkgs/applications/editors/vim/plugins/lua-plugin-names b/pkgs/applications/editors/vim/plugins/lua-plugin-names

The whole patch: https://github.com/NixOS/nixpkgs/commit/3e27c943c9bd9ba1067feb54120567f1488cf05c.patch
