From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] vimPlugins: resolve github repository redirects
Date: Thu, 21 Apr 2022 19:02:12 +0000
Message-ID: <169622.patch.a9135abe0aa3@nixpkgs.nixlore.dev>
In-Reply-To: <169622@nixpkgs.nixlore.dev>
References: <169622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169622/commits/a9135abe0aa3d05bf529d635315a90e4bd5c4a50
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/deprecated.json | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index bdfc403d0653..091de4dedee0 100644
--- a/pkgs/applications/editors/vim/plugins/deprecated.json
+++ b/pkgs/applications/editors/vim/plugins/deprecated.json
@@ -1,6 +1,6 @@
 {
     "TrueZen-nvim": {
-        "date": "2022-07-27",
+        "date": "2022-08-20",
         "new": "true-zen-nvim"
     },
     "compe-tmux": {
