From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins: resolve github repository redirects
Date: Sun, 21 Aug 2022 20:59:11 +0000
Message-ID: <187790.patch.9a46ea093e23@nixpkgs.nixlore.dev>
In-Reply-To: <187790@nixpkgs.nixlore.dev>
References: <187790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187790/commits/9a46ea093e2367150900bff7b872d72ad8754df8
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/deprecated.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index 091de4dedee0..b4f196725358 100644
--- a/pkgs/applications/editors/vim/plugins/deprecated.json
+++ b/pkgs/applications/editors/vim/plugins/deprecated.json
@@ -1,6 +1,6 @@
 {
     "TrueZen-nvim": {
-        "date": "2022-08-20",
+        "date": "2022-08-21",
         "new": "true-zen-nvim"
     },
     "compe-tmux": {
