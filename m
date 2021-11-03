From: "notquiteamonad" <44178347+notquiteamonad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] markdownlint-cli2: init at 0.1.3
Date: Wed, 03 Nov 2021 03:24:46 +0000
Message-ID: <144339.patch.893f2ce061d7@nixpkgs.nixlore.dev>
In-Reply-To: <144339@nixpkgs.nixlore.dev>
References: <144339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144339/commits/893f2ce061d709b97071adeb016d5b310a2475f4
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/node-packages.json | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
index a503974d5fca..474f50a032cb 100644
--- a/pkgs/development/node-packages/node-packages.json
+++ b/pkgs/development/node-packages/node-packages.json
@@ -177,6 +177,7 @@
 , "lua-fmt"
 , "madoko"
 , "markdownlint-cli"
+, "markdownlint-cli2"
 , "markdown-link-check"
 , {"markdown-preview-nvim": "../../misc/vim-plugins/markdown-preview-nvim"}
 , "mastodon-bot"
