From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vimPlugins: resolve github repository redirects
Date: Sat, 19 Aug 2023 22:59:27 +0000
Message-ID: <250267.patch.e65a7fcd014b@nixpkgs.nixlore.dev>
In-Reply-To: <250267@nixpkgs.nixlore.dev>
References: <250267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250267/commits/e65a7fcd014b640bca9a97ae864cb6cf13900e5c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/deprecated.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index dec498313126..6af384ac78fd 100644
--- a/pkgs/applications/editors/vim/plugins/deprecated.json
+++ b/pkgs/applications/editors/vim/plugins/deprecated.json
@@ -20,8 +20,8 @@
         "new": "neodev-nvim"
     },
     "nvchad-extensions": {
-      "date": "2023-08-19",
-      "new": "nvchad-ui"
+        "date": "2023-08-19",
+        "new": "nvchad-ui"
     },
     "nvim-bufferline-lua": {
         "date": "2021-08-22",
