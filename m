From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] vimPlugins.vim-svelte: etc
Date: Mon, 10 Jan 2022 21:31:00 +0000
Message-ID: <154341.patch.6880b510e41d@nixpkgs.nixlore.dev>
In-Reply-To: <154341@nixpkgs.nixlore.dev>
References: <154341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154341/commits/6880b510e41d057fd330bfb4b0e5ce238056ad19
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed sha256
---
 pkgs/misc/vim-plugins/generated.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
index a74a828278e4..44ca3c6609f8 100644
--- a/pkgs/misc/vim-plugins/generated.nix
+++ b/pkgs/misc/vim-plugins/generated.nix
@@ -10527,7 +10527,7 @@ final: prev:
       owner = "evanleck";
       repo = "vim-svelte";
       rev = "5f88e5a0fe7dcece0008dae3453edbd99153a042";
-      sha256 = "1467b0bfnn8scgni405xfsj3zk8vfgj44mnm1lvr9ir696r2gmp0";
+      sha256 = "0p941kcqnv4wgcybmhnpzrvxm2y9d2fkd4n186zav7mwfzn736jq";
     };
     meta.homepage = "https://github.com/evanleck/vim-svelte/";
   };
