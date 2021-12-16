From: "bandithedoge" <bandithedoge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] vimPlugins: resolve github repository redirects
Date: Thu, 16 Dec 2021 15:19:11 +0000
Message-ID: <150977.patch.3f6179c72a2c@nixpkgs.nixlore.dev>
In-Reply-To: <150977@nixpkgs.nixlore.dev>
References: <150977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150977/commits/3f6179c72a2c01220a6e0e0aa95f6f4bf06f36b6
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/deprecated.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/deprecated.json b/pkgs/misc/vim-plugins/deprecated.json
index 4a176479e861..e2fd62588b65 100644
--- a/pkgs/misc/vim-plugins/deprecated.json
+++ b/pkgs/misc/vim-plugins/deprecated.json
@@ -1,6 +1,6 @@
 {
     "compe-tmux": {
-        "date": "2021-12-15",
+        "date": "2021-12-16",
         "new": "cmp-tmux"
     },
     "gist-vim": {
