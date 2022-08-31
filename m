From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vimPlugins: resolve github repository redirects
Date: Wed, 31 Aug 2022 10:00:48 +0000
Message-ID: <189094.patch.9b7c605de9f7@nixpkgs.nixlore.dev>
In-Reply-To: <189094@nixpkgs.nixlore.dev>
References: <189094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189094/commits/9b7c605de9f7ae83c61ee9d5e3ec45e7e1601282
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/deprecated.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index b4f196725358..9bc81a31693e 100644
--- a/pkgs/applications/editors/vim/plugins/deprecated.json
+++ b/pkgs/applications/editors/vim/plugins/deprecated.json
@@ -1,6 +1,6 @@
 {
     "TrueZen-nvim": {
-        "date": "2022-08-21",
+        "date": "2022-08-31",
         "new": "true-zen-nvim"
     },
     "compe-tmux": {
