From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins: resolve github repository redirects
Date: Mon, 20 Dec 2021 20:04:54 +0000
Message-ID: <151454.patch.c07c8feb2c6d@nixpkgs.nixlore.dev>
In-Reply-To: <151454@nixpkgs.nixlore.dev>
References: <151454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151454/commits/c07c8feb2c6da3a23a4bdafb50e2436a87b3eb82
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/deprecated.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/deprecated.json b/pkgs/misc/vim-plugins/deprecated.json
index a0abc5190bac..556a81ead9c4 100644
--- a/pkgs/misc/vim-plugins/deprecated.json
+++ b/pkgs/misc/vim-plugins/deprecated.json
@@ -1,6 +1,6 @@
 {
     "compe-tmux": {
-        "date": "2021-12-18",
+        "date": "2021-12-20",
         "new": "cmp-tmux"
     },
     "gist-vim": {
