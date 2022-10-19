From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins: resolve github repository redirects
Date: Wed, 19 Oct 2022 02:10:02 +0000
Message-ID: <196678.patch.2f80fbbeab8d@nixpkgs.nixlore.dev>
In-Reply-To: <196678@nixpkgs.nixlore.dev>
References: <196678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196678/commits/2f80fbbeab8dbc1a1d8887d816b26672cfd15706
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/deprecated.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index 34e3e0800c7b..1029a89a62f6 100644
--- a/pkgs/applications/editors/vim/plugins/deprecated.json
+++ b/pkgs/applications/editors/vim/plugins/deprecated.json
@@ -12,7 +12,7 @@
         "new": "vim-gist"
     },
     "lua-dev-nvim": {
-        "date": "2022-10-17",
+        "date": "2022-10-18",
         "new": "neodev-nvim"
     },
     "nvim-bufferline-lua": {
