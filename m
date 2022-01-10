From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] vimPlugins.coc-svelte: etc
Date: Mon, 10 Jan 2022 21:30:57 +0000
Message-ID: <154341.patch.7c9f25275cde@nixpkgs.nixlore.dev>
In-Reply-To: <154341@nixpkgs.nixlore.dev>
References: <154341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154341/commits/7c9f25275cde747b9d0b6116e92cde93d4b72509
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed sha256

Co-authored-by: Jonathan Ringer <jonringer@users.noreply.github.com>
---
 pkgs/misc/vim-plugins/generated.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index 22277eedcc6c..d9343b411db7 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -898,7 +898,7 @@ final: prev:
       owner = "coc-extensions";
       repo = "coc-svelte";
       rev = "5743da35da727ce8bf8a8b9733ee7ff61d476b4e";
-      sha256 = "1467b0bfnn8scgni405xfsj3zk8vfgj44mnm1lvr9ir696r2gmp0";
+      sha256 = "0p941kcqnv4wgcybmhnpzrvxm2y9d2fkd4n186zav7mwfzn736jq";
     };
     meta.homepage = "https://github.com/coc-extensions/coc-svelte/";
   };
