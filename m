From: "softsun2" <peyton.okubo13@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/32] vimPlugins: update
Date: Sun, 04 Sep 2022 21:42:57 +0000
Message-ID: <189775.patch.6bddad5c9a1b@nixpkgs.nixlore.dev>
In-Reply-To: <189775@nixpkgs.nixlore.dev>
References: <189775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189775/commits/6bddad5c9a1b0a497d1b06b8aa26dda82f10aab8
X-GitHub-Login: Softsun2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 6727f3a23802..a44884717c84 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5140,7 +5140,7 @@ final: prev:
     src = fetchFromGitHub {
       owner = "kyazdani42";
       repo = "nvim-tree.lua";
-      rev = "e282420111929e2af2efca6f3fe31f95985d4a5b";
+      rev = "b83e06f7feeeaac08d59430903c729132f03c4cd";
       sha256 = "1x0zjn1p3m416952n4bbqb0wx420p3bbp7fc00anhska2ydw7qvq";
     };
     meta.homepage = "https://github.com/kyazdani42/nvim-tree.lua/";
