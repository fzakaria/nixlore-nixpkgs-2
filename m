From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] vimPlugins.coc-svelte: etc
Date: Mon, 10 Jan 2022 21:30:59 +0000
Message-ID: <154341.patch.edccc864c78c@nixpkgs.nixlore.dev>
In-Reply-To: <154341@nixpkgs.nixlore.dev>
References: <154341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154341/commits/edccc864c78c12abe762500c17a21f9c3f2183e5
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed sha256
---
 pkgs/misc/vim-plugins/generated.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index a67b8a4bbb55..a74a828278e4 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -898,7 +898,7 @@ final: prev:
       owner = "coc-extensions";
       repo = "coc-svelte";
       rev = "5743da35da727ce8bf8a8b9733ee7ff61d476b4e";
-      sha256 = "0p941kcqnv4wgcybmhnpzrvxm2y9d2fkd4n186zav7mwfzn736jq";
+      sha256 = "1467b0bfnn8scgni405xfsj3zk8vfgj44mnm1lvr9ir696r2gmp0";
     };
     meta.homepage = "https://github.com/coc-extensions/coc-svelte/";
   };
