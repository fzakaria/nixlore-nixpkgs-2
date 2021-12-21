From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins: resolve github repository redirects
Date: Tue, 21 Dec 2021 21:10:46 +0000
Message-ID: <151640.patch.b1a62ce29ae2@nixpkgs.nixlore.dev>
In-Reply-To: <151640@nixpkgs.nixlore.dev>
References: <151640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151640/commits/b1a62ce29ae23127811e79a41085c9884f4dd740
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/deprecated.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/deprecated.json b/pkgs/misc/vim-plugins/deprecated.json
index 556a81ead9c4..b185aa7483d8 100644
--- a/pkgs/misc/vim-plugins/deprecated.json
+++ b/pkgs/misc/vim-plugins/deprecated.json
@@ -1,6 +1,6 @@
 {
     "compe-tmux": {
-        "date": "2021-12-20",
+        "date": "2021-12-21",
         "new": "cmp-tmux"
     },
     "gist-vim": {
